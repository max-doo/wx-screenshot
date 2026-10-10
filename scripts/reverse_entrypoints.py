"""Static Qt metadata and selected function analysis; no Tencent code execution."""
import argparse
import bisect
import json
from pathlib import Path
import re
import struct
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'artifacts/research-deps'))
import capstone
import pefile

INSTALL = Path(r'D:\Program Files (x86)\Tencent\Weixin')
DLL = max(INSTALL.glob('*/Weixin.dll'),key=lambda p:tuple(int(n) for n in p.parent.name.split('.')))


class Image:
    def __init__(self, path=DLL):
        self.path = path
        self.pe = pefile.PE(str(path), fast_load=True)
        self.data = path.read_bytes()
        self.base = self.pe.OPTIONAL_HEADER.ImageBase
        sec = next(s for s in self.pe.sections if s.Name.startswith(b'.pdata'))
        self.functions = list(struct.iter_unpack('<III', sec.get_data()[:sec.Misc_VirtualSize]))
        self.starts = [f[0] for f in self.functions]
        self.cs = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_64)
        self.cs.detail = True

    def bytes(self, rva, size):
        return self.pe.get_data(rva, size)

    def bounds(self, rva):
        i = bisect.bisect_right(self.starts, rva) - 1
        if i >= 0 and self.functions[i][0] <= rva < self.functions[i][1]:
            return self.functions[i][:2]
        return (rva, rva + 512)

    def disasm(self, rva, limit=160):
        start, end = self.bounds(rva)
        print('FUNCTION', hex(start), hex(end), 'size', end-start)
        for n, ins in enumerate(self.cs.disasm(self.bytes(start, end-start), self.base+start)):
            if n >= limit:
                print('...'); break
            refs = []
            for op in ins.operands:
                if op.type == capstone.x86.X86_OP_MEM and op.mem.base == capstone.x86.X86_REG_RIP:
                    target = ins.address + ins.size + op.mem.disp - self.base
                    raw = self.bytes(target, 100).split(b'\0')[0]
                    label = repr(raw.decode('ascii')) if len(raw) >= 4 and all(32 <= c < 127 for c in raw) else ''
                    refs.append(hex(target) + ' ' + label)
            print(hex(ins.address-self.base), ins.mnemonic, ins.op_str, '; '+ ', '.join(refs) if refs else '')

    def metadata(self, name):
        raw = name.encode()
        # Qt class names can also appear in diagnostic strings before moc data.
        o = self.data.rindex(raw + b'\0')
        for count in range(1,300):
            st = o-count*24
            if struct.unpack_from('<ii', self.data, st) != (-1,len(raw)): continue
            if struct.unpack_from('<q', self.data, st+16)[0] != count*24: continue
            strings = []
            for i in range(count):
                a = st+i*24
                size = struct.unpack_from('<i', self.data, a+4)[0]
                rel = struct.unpack_from('<q', self.data, a+16)[0]
                strings.append(self.data[a+rel:a+rel+size].decode(errors='replace'))
            strrva = self.pe.get_rva_from_offset(st)
            refs = [m.start() for m in re.finditer(re.escape(struct.pack('<Q',self.base+strrva)), self.data)]
            results = []
            for r in refs:
                ptrs = struct.unpack_from('<6Q', self.data, r-8)
                md = self.pe.get_offset_from_rva(ptrs[2]-self.base)
                header = struct.unpack_from('<14I', self.data, md)
                methods = []
                for j in range(header[4]):
                    fields = struct.unpack_from('<5I',self.data,md+(header[5]+j*5)*4)
                    params = struct.unpack_from('<'+ 'I'*(1+fields[1]*2),self.data,md+fields[2]*4)
                    methods.append({'index':j,'name':strings[fields[0]],'flags':fields[4],'parameters':list(params)})
                results.append({'class':name,'strings':strings,'stringdata_rva':hex(strrva),
                    'static_metaobject_rva':hex(self.pe.get_rva_from_offset(r-8)),
                    'static_metacall_rva':hex(ptrs[3]-self.base),'parent_metaobject_rva':hex(ptrs[0]-self.base),
                    'methods':methods})
            return results
        return []

    def xrefs(self, targets):
        targets = set(targets)
        sec = next(s for s in self.pe.sections if s.Name.startswith(b'.text'))
        code = sec.get_data()
        found = []
        for m in re.finditer(rb'(?=([\x40-\x4f][\x8b\x8d\x89][\x05\x0d\x15\x1d\x25\x2d\x35\x3d].{4}))',code,re.S):
            rva = sec.VirtualAddress+m.start()
            target = rva+7+struct.unpack_from('<i',code,m.start()+3)[0]
            if target in targets: found.append({'rva':hex(rva),'target':hex(target),'function':hex(self.bounds(rva)[0]),'kind':'rip'})
        for m in re.finditer(rb'(?=([\xe8\xe9].{4}))',code,re.S):
            rva = sec.VirtualAddress+m.start()
            target = rva+5+struct.unpack_from('<i',code,m.start()+1)[0]
            if target in targets: found.append({'rva':hex(rva),'target':hex(target),'function':hex(self.bounds(rva)[0]),'kind':'branch'})
        return sorted(found,key=lambda x:int(x['rva'],16))


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--rva', type=lambda x:int(x,0), action='append', default=[])
    parser.add_argument('--metadata', action='store_true')
    parser.add_argument('--xref', type=lambda x:int(x,0), action='append', default=[])
    parser.add_argument('--max', type=int, default=160)
    parser.add_argument('--dll',type=Path,default=DLL)
    args = parser.parse_args()
    image = Image(args.dll)
    if args.metadata:
        out = [item for name in ['weshot::ScreenShoter','mmui::ScreenshotView',
            'mmui::ScreenShotClientService','weshot::WeShot'] for item in image.metadata(name)]
        target = Path(f'artifacts/qt-entrypoints-{args.dll.parent.name}.json')
        target.write_text(json.dumps(out,ensure_ascii=False,indent=2),encoding='utf-8')
        print(json.dumps(out,ensure_ascii=False))
    for rva in args.rva: image.disasm(rva,args.max)
    if args.xref: print(json.dumps(image.xrefs(args.xref)))
