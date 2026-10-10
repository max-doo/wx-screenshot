FUNCTION 0x1d40f90 0x1d4113d size 429
0x1d40f90 push rbp 
0x1d40f91 push rsi 
0x1d40f92 push rdi 
0x1d40f93 push rbx 
0x1d40f94 sub rsp, 0x48 
0x1d40f98 lea rbp, [rsp + 0x40] 
0x1d40f9d mov qword ptr [rbp], 0xfffffffffffffffe 
0x1d40fa5 cmp dword ptr [rcx + 0x100], 2 
0x1d40fac jne 0x181d4112e 
0x1d40fb2 mov rsi, rdx 
0x1d40fb5 mov rdi, rcx 
0x1d40fb8 mov qword ptr [rbp - 0x18], 0 
0x1d40fc0 mov qword ptr [rbp - 0x10], 0xa 
0x1d40fc8 mov qword ptr [rbp - 8], 0xf 
0x1d40fd0 movabs rax, 0x3338312e302e3031 
0x1d40fda mov qword ptr [rbp - 0x20], rax 
0x1d40fde mov word ptr [rbp - 0x18], 0x3336 
0x1d40fe4 call 0x180045d10 
0x1d40fe9 nop  
0x1d40fea mov rdx, qword ptr [rax] 
0x1d40fed mov rcx, rax 
0x1d40ff0 call qword ptr [rdx + 8] 
0x1d40ff3 nop  
0x1d40ff4 add rax, 0x130 
0x1d40ffa lea rdx, [rbp - 0x20] 
0x1d40ffe mov rcx, rax 
0x1d41001 call 0x1826e5040 
0x1d41006 nop  
0x1d41007 mov ebx, eax 
0x1d41009 mov rax, qword ptr [rbp - 8] 
0x1d4100d cmp rax, 0x10 
0x1d41011 jb 0x181d41048 
0x1d41013 mov rcx, qword ptr [rbp - 0x20] 
0x1d41017 lea rdx, [rax + 1] 
0x1d4101b cmp rdx, 0x1000 
0x1d41022 jb 0x181d41043 
0x1d41024 mov r8, qword ptr [rcx - 8] 
0x1d41028 add rcx, -8 
0x1d4102c sub rcx, r8 
0x1d4102f cmp rcx, 0x20 
0x1d41033 jae 0x181d41137 
0x1d41039 add rax, 0x28 
0x1d4103d mov rdx, rax 
0x1d41040 mov rcx, r8 
0x1d41043 call 0x187546460 
0x1d41048 test ebx, ebx 
0x1d4104a jle 0x181d41096 
0x1d4104c mov rcx, rsi 
0x1d4104f call 0x1805bafc0 
0x1d41054 mov rdi, rax 
0x1d41057 mov rcx, rax 
0x1d4105a mov edx, 0xffffffec 
0x1d4105f call qword ptr [rip + 0x9e4924b] ; 0xbb8a2b0 
0x1d41065 and rax, 0xfffffffffff7ffff 
0x1d4106b mov rcx, rdi 
0x1d4106e mov edx, 0xffffffec 
0x1d41073 mov r8, rax 
0x1d41076 call qword ptr [rip + 0x9e4949c] ; 0xbb8a518 
0x1d4107c mov rcx, rsi 
0x1d4107f call 0x1805bafc0 
0x1d41084 mov edx, 1 
0x1d41089 mov rcx, rax 
0x1d4108c call 0x1800762a0 
0x1d41091 jmp 0x181d4112e 
0x1d41096 lea rbx, [rdi + 0x90] 
0x1d4109d mov rcx, rsi 
0x1d410a0 call 0x1805bafc0 
0x1d410a5 mov rsi, rax 
0x1d410a8 mov rdi, qword ptr [rdi + 0x90] 
0x1d410af mov eax, dword ptr [rdi + 4] 
0x1d410b2 mov edx, dword ptr [rdi + 8] 
0x1d410b5 mov ecx, eax 
0x1d410b7 inc ecx 
0x1d410b9 and edx, 0x7fffffff 
0x1d410bf cmp ecx, edx 
0x1d410c1 setbe r8b 
0x1d410c5 mov r9d, dword ptr [rdi] 
0x1d410c8 cmp r9d, 2 
0x1d410cc setb r9b 
0x1d410d0 test r9b, r8b 
0x1d410d3 jne 0x181d410f3 
0x1d410d5 xor r8d, r8d 
0x1d410d8 cmp ecx, edx 
0x1d410da seta r8b 
0x1d410de cmova edx, ecx 
0x1d410e1 shl r8d, 3 
0x1d410e5 mov rcx, rbx 
0x1d410e8 call 0x18052e090 
0x1d410ed mov rdi, qword ptr [rbx] 
0x1d410f0 mov eax, dword ptr [rdi + 4] 
0x1d410f3 test eax, eax 
0x1d410f5 je 0x181d4111c 
0x1d410f7 cmp qword ptr [rdi + 0x10], 0x17 
0x1d410fc ja 0x181d4111e 
0x1d410fe lea rcx, [rip + 0x71d01fb] ; 0x8f11300 'size == 0 || offset < 0 || size_t(offset) >= sizeof(QArrayData)'
0x1d41105 lea rdx, [rip + 0x71d01ac] ; 0x8f112b8 'E:\\x\\x_rel_t7_1\\out\\qt_win_release\\include\\QtCore\\qarraydata.h'
0x1d4110c mov r8d, 0x3b 
0x1d41112 call 0x180152c20 
0x1d41117 mov eax, dword ptr [rdi + 4] 
0x1d4111a jmp 0x181d4111e 
0x1d4111c xor eax, eax 
0x1d4111e add rdi, qword ptr [rdi + 0x10] 
0x1d41122 cdqe  
0x1d41124 mov qword ptr [rdi + rax*8], rsi 
0x1d41128 mov rax, qword ptr [rbx] 
0x1d4112b inc dword ptr [rax + 4] 
0x1d4112e add rsp, 0x48 
0x1d41132 pop rbx 
0x1d41133 pop rdi 
0x1d41134 pop rsi 
0x1d41135 pop rbp 
0x1d41136 ret  
0x1d41137 call 0x1876d88cc 
0x1d4113c int3  
FUNCTION 0x1d41dc0 0x1d41f0c size 332
0x1d41dc0 push rsi 
0x1d41dc1 push rdi 
0x1d41dc2 push rbx 
0x1d41dc3 sub rsp, 0x40 
0x1d41dc7 mov rsi, rcx 
0x1d41dca mov rax, qword ptr [rip + 0x95d9a6f] ; 0xb31b840 
0x1d41dd1 xor rax, rsp 
0x1d41dd4 mov qword ptr [rsp + 0x38], rax 
0x1d41dd9 movdqa xmm0, xmmword ptr [rip + 0x71cedcf] ; 0x8f10bb0 
0x1d41de1 movdqa xmmword ptr [rsp + 0x20], xmm0 
0x1d41de7 lea rdx, [rsp + 0x20] 
0x1d41dec call 0x181d42540 
0x1d41df1 mov rcx, qword ptr [rsi + 0x98] 
0x1d41df8 mov rdx, qword ptr [rcx + 0x28] 
0x1d41dfc mov r8d, dword ptr [rdx + 0x20] 
0x1d41e00 sub r8d, dword ptr [rdx + 0x18] 
0x1d41e04 mov edi, dword ptr [rsi + 0x6c] 
0x1d41e07 lea eax, [r8 + rdi] 
0x1d41e0b add eax, 0xb 
0x1d41e0e cmp eax, dword ptr [rsp + 0x2c] 
0x1d41e12 jle 0x181d41e46 
0x1d41e14 inc r8d 
0x1d41e17 mov eax, dword ptr [rsp + 0x24] 
0x1d41e1b lea r9d, [r8 + rax] 
0x1d41e1f add r9d, 0xa 
0x1d41e23 mov edi, dword ptr [rsi + 0x64] 
0x1d41e26 lea r10d, [rdi - 1] 
0x1d41e2a mov eax, dword ptr [rdx + 0x14] 
0x1d41e2d mov ebx, dword ptr [rdx + 0x1c] 
0x1d41e30 not ebx 
0x1d41e32 mov edx, dword ptr [rsi + 0x68] 
0x1d41e35 add edx, ebx 
0x1d41e37 add edx, eax 
0x1d41e39 cmp r9d, r10d 
0x1d41e3c jg 0x181d41e58 
0x1d41e3e sub edi, r8d 
0x1d41e41 add edi, -0xa 
0x1d41e44 jmp 0x181d41e58 
0x1d41e46 add edi, 0xa 
0x1d41e49 mov eax, dword ptr [rdx + 0x14] 
0x1d41e4c mov ebx, dword ptr [rdx + 0x1c] 
0x1d41e4f not ebx 
0x1d41e51 mov edx, dword ptr [rsi + 0x68] 
0x1d41e54 add edx, ebx 
0x1d41e56 add edx, eax 
0x1d41e58 mov r8d, dword ptr [rsp + 0x20] 
0x1d41e5d add ebx, dword ptr [rsp + 0x28] 
0x1d41e61 add ebx, eax 
0x1d41e63 cmp ebx, r8d 
0x1d41e66 cmovle ebx, r8d 
0x1d41e6a cmp edx, ebx 
0x1d41e6c cmovl ebx, edx 
0x1d41e6f cmp edx, r8d 
0x1d41e72 cmovl ebx, r8d 
0x1d41e76 mov rax, qword ptr [rcx] 
0x1d41e79 mov dl, 1 
0x1d41e7b call qword ptr [rax + 0x58] 
0x1d41e7e call 0x180175e40 
0x1d41e83 cmp eax, 4 
0x1d41e86 jne 0x181d41ec9 
0x1d41e88 mov rcx, qword ptr [rsi + 0xa8] 
0x1d41e8f mov rax, qword ptr [rsi + 0x98] 
0x1d41e96 mov rax, qword ptr [rax + 0x28] 
0x1d41e9a movq xmm0, qword ptr [rax + 0x1c] 
0x1d41e9f movq xmm1, qword ptr [rax + 0x14] 
0x1d41ea4 psubd xmm0, xmm1 
0x1d41ea8 pcmpeqd xmm1, xmm1 
0x1d41eac psubd xmm0, xmm1 
0x1d41eb0 movq qword ptr [rsp + 0x30], xmm0 
0x1d41eb6 lea rdx, [rsp + 0x30] 
0x1d41ebb call 0x1805c2fe0 
0x1d41ec0 mov rcx, qword ptr [rsi + 0xa8] 
0x1d41ec7 jmp 0x181d41ed0 
0x1d41ec9 mov rcx, qword ptr [rsi + 0x98] 
0x1d41ed0 mov dword ptr [rsp + 0x30], ebx 
0x1d41ed4 mov dword ptr [rsp + 0x34], edi 
0x1d41ed8 lea rdx, [rsp + 0x30] 
0x1d41edd call 0x1805c9e10 
0x1d41ee2 mov rax, qword ptr [rsp + 0x38] 
0x1d41ee7 xor rax, rsp 
0x1d41eea mov rcx, qword ptr [rip + 0x95d994f] ; 0xb31b840 
0x1d41ef1 cmp rcx, rax 
0x1d41ef4 jne 0x181d41efe 
0x1d41ef6 add rsp, 0x40 
0x1d41efa pop rbx 
0x1d41efb pop rdi 
0x1d41efc pop rsi 
0x1d41efd ret  
0x1d41efe mov rcx, qword ptr [rsp + 0x38] 
0x1d41f03 xor rcx, rsp 
0x1d41f06 call 0x1875465e0 
0x1d41f0b int3  
FUNCTION 0x1d41f10 0x1d42459 size 1353
0x1d41f10 push rbp 
0x1d41f11 push rsi 
0x1d41f12 push rdi 
0x1d41f13 push rbx 
0x1d41f14 sub rsp, 0xa8 
0x1d41f1b lea rbp, [rsp + 0x80] 
0x1d41f23 movaps xmmword ptr [rbp + 0x10], xmm7 
0x1d41f27 movaps xmmword ptr [rbp], xmm6 
0x1d41f2b mov qword ptr [rbp - 8], 0xfffffffffffffffe 
0x1d41f33 mov rsi, rcx 
0x1d41f36 add rcx, 0x10 
0x1d41f3a mov rax, qword ptr [rsi + 0x10] 
0x1d41f3e mov edx, 0xc 
0x1d41f43 call qword ptr [rax + 0x18] 
0x1d41f46 xorps xmm7, xmm7 
0x1d41f49 cvtsi2sd xmm7, eax 
0x1d41f4d mulsd xmm7, qword ptr [rip + 0x72793db] ; 0x8fbb330 
0x1d41f55 movsd qword ptr [rbp - 0x40], xmm7 
0x1d41f5a movaps xmm6, xmmword ptr [rip + 0x71cec4f] ; 0x8f10bb0 
0x1d41f61 movaps xmmword ptr [rbp - 0x50], xmm6 
0x1d41f65 movaps xmmword ptr [rbp - 0x60], xmm6 
0x1d41f69 lea rdi, [rbp - 0x60] 
0x1d41f6d mov rcx, rdi 
0x1d41f70 call 0x18052f980 
0x1d41f75 mov qword ptr [rbp - 0x38], rdi 
0x1d41f79 mov qword ptr [rbp - 0x30], rsi 
0x1d41f7d lea rax, [rbp - 0x40] 
0x1d41f81 mov qword ptr [rbp - 0x28], rax 
0x1d41f85 lea rcx, [rsi + 0xe0] 
0x1d41f8c lea rdx, [rbp - 0x20] 
0x1d41f90 call 0x180530b30 
0x1d41f95 nop  
0x1d41f96 movapd xmm0, xmmword ptr [rip + 0x7208752] ; 0x8f4a6f0 
0x1d41f9e andpd xmm0, xmm7 
0x1d41fa2 movsd xmm1, qword ptr [rip + 0x72089d6] ; 0x8f4a980 
0x1d41faa ucomisd xmm1, xmm0 
0x1d41fae jb 0x181d41fc9 
0x1d41fb0 lea rcx, [rip + 0x7635c21] ; 0x9377bd8 '!qFuzzyIsNull(c)'
0x1d41fb7 lea rdx, [rip + 0x7635bda] ; 0x9377b98 'E:\\x\\x_rel_t7_1\\out\\qt_win_release\\include\\QtCore\\qsize.h'
0x1d41fbe mov r8d, 0xca 
0x1d41fc4 call 0x180152c20 
0x1d41fc9 xorps xmm0, xmm0 
0x1d41fcc cvtsi2sd xmm0, dword ptr [rbp - 0x1c] 
0x1d41fd1 divsd xmm0, xmm7 
0x1d41fd5 xorpd xmm1, xmm1 
0x1d41fd9 ucomisd xmm0, xmm1 
0x1d41fdd jae 0x181d4200b 
0x1d41fdf movsd xmm1, qword ptr [rip + 0x7212bb1] ; 0x8f54b98 
0x1d41fe7 addsd xmm1, xmm0 
0x1d41feb cvttsd2si eax, xmm1 
0x1d41fef cvttpd2dq xmm1, xmm1 
0x1d41ff3 cvtdq2pd xmm1, xmm1 
0x1d41ff7 subsd xmm0, xmm1 
0x1d41ffb addsd xmm0, qword ptr [rip + 0x7212b8d] ; 0x8f54b90 
0x1d42003 cvttsd2si edi, xmm0 
0x1d42007 add edi, eax 
0x1d42009 jmp 0x181d42017 
0x1d4200b addsd xmm0, qword ptr [rip + 0x7212b7d] ; 0x8f54b90 
0x1d42013 cvttsd2si edi, xmm0 
0x1d42017 xorps xmm0, xmm0 
0x1d4201a cvtsi2sd xmm0, dword ptr [rbp - 0x20] 
0x1d4201f divsd xmm0, xmm7 
0x1d42023 xorpd xmm1, xmm1 
0x1d42027 ucomisd xmm0, xmm1 
0x1d4202b jae 0x181d42059 
0x1d4202d movsd xmm1, qword ptr [rip + 0x7212b63] ; 0x8f54b98 
0x1d42035 addsd xmm1, xmm0 
0x1d42039 cvttsd2si eax, xmm1 
0x1d4203d cvttpd2dq xmm1, xmm1 
0x1d42041 cvtdq2pd xmm1, xmm1 
0x1d42045 subsd xmm0, xmm1 
0x1d42049 addsd xmm0, qword ptr [rip + 0x7212b3f] ; 0x8f54b90 
0x1d42051 cvttsd2si ebx, xmm0 
0x1d42055 add ebx, eax 
0x1d42057 jmp 0x181d42065 
0x1d42059 addsd xmm0, qword ptr [rip + 0x7212b2f] ; 0x8f54b90 
0x1d42061 cvttsd2si ebx, xmm0 
0x1d42065 mov rax, rdi 
0x1d42068 shl rax, 0x20 
0x1d4206c mov ecx, ebx 
0x1d4206e or rcx, rax 
0x1d42071 mov qword ptr [rbp - 0x10], rcx 
0x1d42075 mov eax, dword ptr [rsi + 0x100] 
0x1d4207b cmp eax, 2 
0x1d4207e je 0x181d421a5 
0x1d42084 cmp eax, 1 
0x1d42087 je 0x181d4211f 
0x1d4208d xorpd xmm7, xmm7 
0x1d42091 test eax, eax 
0x1d42093 jne 0x181d423c7 
0x1d42099 movaps xmmword ptr [rbp - 0x20], xmm6 
0x1d4209d lea rdx, [rbp - 0x20] 
0x1d420a1 mov rcx, rsi 
0x1d420a4 call 0x181d42540 
0x1d420a9 nop  
0x1d420aa mov eax, dword ptr [rbp - 0x18] 
0x1d420ad sub eax, dword ptr [rsi + 0x68] 
0x1d420b0 add eax, -0x18 
0x1d420b3 test eax, eax 
0x1d420b5 cmovle eax, ebx 
0x1d420b8 add eax, eax 
0x1d420ba lea eax, [rax + rax*4] 
0x1d420bd cdq  
0x1d420be idiv ebx 
0x1d420c0 xorps xmm0, xmm0 
0x1d420c3 cvtsi2sd xmm0, eax 
0x1d420c7 mulsd xmm0, qword ptr [rip + 0x760c811] ; 0x934e8e0 
0x1d420cf minsd xmm0, qword ptr [rip + 0x73a7959] ; 0x90e9a30 
0x1d420d7 xorps xmm1, xmm1 
0x1d420da cvtsi2sd xmm1, ebx 
0x1d420de mulsd xmm1, xmm0 
0x1d420e2 xorpd xmm2, xmm2 
0x1d420e6 ucomisd xmm1, xmm2 
0x1d420ea jae 0x181d42330 
0x1d420f0 movsd xmm2, qword ptr [rip + 0x7212aa0] ; 0x8f54b98 
0x1d420f8 addsd xmm2, xmm1 
0x1d420fc cvttsd2si ecx, xmm2 
0x1d42100 cvttpd2dq xmm2, xmm2 
0x1d42104 cvtdq2pd xmm2, xmm2 
0x1d42108 subsd xmm1, xmm2 
0x1d4210c addsd xmm1, qword ptr [rip + 0x7212a7c] ; 0x8f54b90 
0x1d42114 cvttsd2si eax, xmm1 
0x1d42118 add eax, ecx 
0x1d4211a jmp 0x181d4233c 
0x1d4211f movaps xmmword ptr [rbp - 0x20], xmm6 
0x1d42123 lea rdx, [rbp - 0x20] 
0x1d42127 mov rcx, rsi 
0x1d4212a call 0x181d42540 
0x1d4212f nop  
0x1d42130 mov eax, dword ptr [rsi + 0x60] 
0x1d42133 sub eax, dword ptr [rbp - 0x20] 
0x1d42136 add eax, -0x19 
0x1d42139 test eax, eax 
0x1d4213b cmovle eax, ebx 
0x1d4213e add eax, eax 
0x1d42140 lea eax, [rax + rax*4] 
0x1d42143 cdq  
0x1d42144 idiv ebx 
0x1d42146 xorps xmm0, xmm0 
0x1d42149 cvtsi2sd xmm0, eax 
0x1d4214d mulsd xmm0, qword ptr [rip + 0x760c78b] ; 0x934e8e0 
0x1d42155 minsd xmm0, qword ptr [rip + 0x73a78d3] ; 0x90e9a30 
0x1d4215d xorps xmm1, xmm1 
0x1d42160 cvtsi2sd xmm1, ebx 
0x1d42164 mulsd xmm1, xmm0 
0x1d42168 xorpd xmm2, xmm2 
0x1d4216c ucomisd xmm1, xmm2 
0x1d42170 jae 0x181d42297 
0x1d42176 movsd xmm2, qword ptr [rip + 0x7212a1a] ; 0x8f54b98 
0x1d4217e addsd xmm2, xmm1 
0x1d42182 cvttsd2si ecx, xmm2 
0x1d42186 cvttpd2dq xmm2, xmm2 
0x1d4218a cvtdq2pd xmm2, xmm2 
0x1d4218e subsd xmm1, xmm2 
0x1d42192 addsd xmm1, qword ptr [rip + 0x72129f6] ; 0x8f54b90 
0x1d4219a cvttsd2si eax, xmm1 
0x1d4219e add eax, ecx 
0x1d421a0 jmp 0x181d422a3 
0x1d421a5 mov eax, dword ptr [rsi + 0x68] 
0x1d421a8 sub eax, dword ptr [rsi + 0x60] 
0x1d421ab inc eax 
0x1d421ad xorps xmm1, xmm1 
0x1d421b0 cvtsi2sd xmm1, eax 
0x1d421b4 movsd xmm0, qword ptr [rip + 0x76355f4] ; 0x93777b0 
0x1d421bc divsd xmm0, xmm1 
0x1d421c0 xorps xmm1, xmm1 
0x1d421c3 cvtsi2sd xmm1, ebx 
0x1d421c7 mulsd xmm1, xmm0 
0x1d421cb xorpd xmm2, xmm2 
0x1d421cf ucomisd xmm1, xmm2 
0x1d421d3 jae 0x181d42201 
0x1d421d5 movsd xmm2, qword ptr [rip + 0x72129bb] ; 0x8f54b98 
0x1d421dd addsd xmm2, xmm1 
0x1d421e1 cvttsd2si eax, xmm2 
0x1d421e5 cvttpd2dq xmm2, xmm2 
0x1d421e9 cvtdq2pd xmm2, xmm2 
0x1d421ed subsd xmm1, xmm2 
0x1d421f1 addsd xmm1, qword ptr [rip + 0x7212997] ; 0x8f54b90 
0x1d421f9 cvttsd2si ecx, xmm1 
0x1d421fd add ecx, eax 
0x1d421ff jmp 0x181d4220d 
0x1d42201 addsd xmm1, qword ptr [rip + 0x7212987] ; 0x8f54b90 
0x1d42209 cvttsd2si ecx, xmm1 
0x1d4220d mov r8d, dword ptr [rsi + 0x6c] 
0x1d42211 mov eax, dword ptr [rsi + 0x64] 
0x1d42214 mov dword ptr [rbp - 0x10], ecx 
0x1d42217 xorps xmm1, xmm1 
0x1d4221a cvtsi2sd xmm1, edi 
0x1d4221e mulsd xmm0, xmm1 
0x1d42222 xorpd xmm1, xmm1 
0x1d42226 ucomisd xmm0, xmm1 
0x1d4222a jae 0x181d42258 
0x1d4222c movsd xmm1, qword ptr [rip + 0x7212964] ; 0x8f54b98 
0x1d42234 addsd xmm1, xmm0 
0x1d42238 cvttsd2si edx, xmm1 
0x1d4223c cvttpd2dq xmm1, xmm1 
0x1d42240 cvtdq2pd xmm1, xmm1 
0x1d42244 subsd xmm0, xmm1 
0x1d42248 addsd xmm0, qword ptr [rip + 0x7212940] ; 0x8f54b90 
0x1d42250 cvttsd2si ecx, xmm0 
0x1d42254 add ecx, edx 
0x1d42256 jmp 0x181d42264 
0x1d42258 addsd xmm0, qword ptr [rip + 0x7212930] ; 0x8f54b90 
0x1d42260 cvttsd2si ecx, xmm0 
0x1d42264 mov dword ptr [rbp - 0xc], ecx 
0x1d42267 sub r8d, eax 
0x1d4226a add r8d, -0x63 
0x1d4226e lea rcx, [rbp - 0x38] 
0x1d42272 lea rdx, [rbp - 0x10] 
0x1d42276 call 0x181d46fb0 
0x1d4227b nop  
0x1d4227c movq xmm7, qword ptr [rsi + 0x68] 
0x1d42281 movq xmm0, qword ptr [rbp - 0x10] 
0x1d42286 psubd xmm7, xmm0 
0x1d4228a paddd xmm7, xmmword ptr [rip + 0x763552e] ; 0x93777c0 
0x1d42292 jmp 0x181d423c7 
0x1d42297 addsd xmm1, qword ptr [rip + 0x72128f1] ; 0x8f54b90 
0x1d4229f cvttsd2si eax, xmm1 
0x1d422a3 mov dword ptr [rbp - 0x10], eax 
0x1d422a6 xorps xmm1, xmm1 
0x1d422a9 cvtsi2sd xmm1, edi 
0x1d422ad mulsd xmm0, xmm1 
0x1d422b1 xorpd xmm1, xmm1 
0x1d422b5 ucomisd xmm0, xmm1 
0x1d422b9 jae 0x181d422e7 
0x1d422bb movsd xmm1, qword ptr [rip + 0x72128d5] ; 0x8f54b98 
0x1d422c3 addsd xmm1, xmm0 
0x1d422c7 cvttsd2si ecx, xmm1 
0x1d422cb cvttpd2dq xmm1, xmm1 
0x1d422cf cvtdq2pd xmm1, xmm1 
0x1d422d3 subsd xmm0, xmm1 
0x1d422d7 addsd xmm0, qword ptr [rip + 0x72128b1] ; 0x8f54b90 
0x1d422df cvttsd2si eax, xmm0 
0x1d422e3 add eax, ecx 
0x1d422e5 jmp 0x181d422f3 
0x1d422e7 addsd xmm0, qword ptr [rip + 0x72128a1] ; 0x8f54b90 
0x1d422ef cvttsd2si eax, xmm0 
0x1d422f3 mov dword ptr [rbp - 0xc], eax 
0x1d422f6 mov r8d, dword ptr [rsi + 0x6c] 
0x1d422fa add r8d, -0xc 
0x1d422fe lea rcx, [rbp - 0x38] 
0x1d42302 lea rdx, [rbp - 0x10] 
0x1d42306 call 0x181d46fb0 
0x1d4230b nop  
0x1d4230c movd xmm0, dword ptr [rsi + 0x6c] 
0x1d42311 movd xmm7, dword ptr [rsi + 0x60] 
0x1d42316 punpckldq xmm7, xmm0 
0x1d4231a movq xmm0, qword ptr [rbp - 0x10] 
0x1d4231f psubd xmm7, xmm0 
0x1d42323 paddd xmm7, xmmword ptr [rip + 0x76354a5] ; 0x93777d0 
0x1d4232b jmp 0x181d423c7 
0x1d42330 addsd xmm1, qword ptr [rip + 0x7212858] ; 0x8f54b90 
0x1d42338 cvttsd2si eax, xmm1 
0x1d4233c mov dword ptr [rbp - 0x10], eax 
0x1d4233f xorps xmm1, xmm1 
0x1d42342 cvtsi2sd xmm1, edi 
0x1d42346 mulsd xmm0, xmm1 
0x1d4234a xorpd xmm1, xmm1 
0x1d4234e ucomisd xmm0, xmm1 
0x1d42352 jae 0x181d42380 
0x1d42354 movsd xmm1, qword ptr [rip + 0x721283c] ; 0x8f54b98 
0x1d4235c addsd xmm1, xmm0 
0x1d42360 cvttsd2si ecx, xmm1 
0x1d42364 cvttpd2dq xmm1, xmm1 
0x1d42368 cvtdq2pd xmm1, xmm1 
0x1d4236c subsd xmm0, xmm1 
0x1d42370 addsd xmm0, qword ptr [rip + 0x7212818] ; 0x8f54b90 
0x1d42378 cvttsd2si eax, xmm0 
0x1d4237c add eax, ecx 
0x1d4237e jmp 0x181d4238c 
0x1d42380 addsd xmm0, qword ptr [rip + 0x7212808] ; 0x8f54b90 
0x1d42388 cvttsd2si eax, xmm0 
0x1d4238c mov dword ptr [rbp - 0xc], eax 
0x1d4238f mov r8d, dword ptr [rsi + 0x6c] 
0x1d42393 add r8d, -0xc 
0x1d42397 lea rcx, [rbp - 0x38] 
0x1d4239b lea rdx, [rbp - 0x10] 
0x1d4239f call 0x181d46fb0 
0x1d423a4 nop  
0x1d423a5 movq xmm7, qword ptr [rsi + 0x68] 
0x1d423aa movd xmm0, dword ptr [rbp - 0xc] 
0x1d423af movdqa xmm1, xmmword ptr [rip + 0x7635429] ; 0x93777e0 
0x1d423b7 punpckldq xmm1, xmm0 
0x1d423bb psubd xmm7, xmm1 
0x1d423bf paddd xmm7, xmmword ptr [rip + 0x7279029] ; 0x8fbb3f0 
0x1d423c7 call 0x180175e40 
0x1d423cc nop  
0x1d423cd mov rcx, qword ptr [rsi + 0x88] 
0x1d423d4 cmp eax, 4 
0x1d423d7 jne 0x181d4240c 
0x1d423d9 lea rdx, [rbp - 0x10] 
0x1d423dd call 0x1805c2fe0 
0x1d423e2 nop  
0x1d423e3 mov rcx, qword ptr [rsi + 0xb0] 
0x1d423ea lea rdx, [rbp - 0x10] 
0x1d423ee call 0x1805c2fe0 
0x1d423f3 nop  
0x1d423f4 mov rcx, qword ptr [rsi + 0xb0] 
0x1d423fb movlpd qword ptr [rbp - 0x20], xmm7 
0x1d42400 lea rdx, [rbp - 0x20] 
0x1d42404 call 0x1805c9e10 
0x1d42409 nop  
0x1d4240a jmp 0x181d4242c 
0x1d4240c movlpd qword ptr [rbp - 0x20], xmm7 
0x1d42411 lea rdx, [rbp - 0x20] 
0x1d42415 call 0x1805c9e10 
0x1d4241a nop  
0x1d4241b mov rcx, qword ptr [rsi + 0x88] 
0x1d42422 lea rdx, [rbp - 0x10] 
0x1d42426 call 0x1805c2fe0 
0x1d4242b nop  
0x1d4242c mov rcx, qword ptr [rsi + 0x88] 
0x1d42433 mov rax, qword ptr [rcx] 
0x1d42436 mov dl, 1 
0x1d42438 call qword ptr [rax + 0x58] 
0x1d4243b nop  
0x1d4243c lea rcx, [rbp - 0x60] 
0x1d42440 call 0x180530300 
0x1d42445 movaps xmm6, xmmword ptr [rbp] 
0x1d42449 movaps xmm7, xmmword ptr [rbp + 0x10] 
0x1d4244d add rsp, 0xa8 
0x1d42454 pop rbx 
0x1d42455 pop rdi 
0x1d42456 pop rsi 
0x1d42457 pop rbp 
0x1d42458 ret  
