#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <stdio.h>
#include <stdint.h>
#include <string.h>
#include <stdlib.h>

// Research host for the exact SHA-256 checked by run_native_probe.py.
// Never calls WeChatMain, injects another process or edits installation files.
static unsigned char* image;
static const char* phase = "init";
static void stage(const char* name) { phase=name; printf("stage=%s\n",name); fflush(stdout); }
template<class T> T fn(uintptr_t rva) { return reinterpret_cast<T>(image+rva); }

// Diagnostic replacement for the remote feature-config lookup only. Its result
// contains an empty small std::string at +8. Callers then use their own defaults.
// The installed DLL on disk and all other processes remain untouched.
static void* emptyFeatureConfig(void* out,void*,int) {
    memset(out,0,48);*(uintptr_t*)((char*)out+0x20)=15;return out;
}
static bool patch(uintptr_t rva,const void* bytes,size_t size) {
    DWORD old=0;
    if (!VirtualProtect(image+rva,size,PAGE_EXECUTE_READWRITE,&old)) return false;
    memcpy(image+rva,bytes,size);FlushInstructionCache(GetCurrentProcess(),image+rva,size);
    DWORD ignored=0;VirtualProtect(image+rva,size,old,&ignored);
    printf("host_only_patch=%llx size=%zu\n",(unsigned long long)rva,size);fflush(stdout);return true;
}
static bool redirect(uintptr_t rva,void* target) {
    unsigned char jump[12]={0x48,0xb8};memcpy(jump+2,&target,8);
    jump[10]=0xff;jump[11]=0xe0;return patch(rva,jump,sizeof(jump));
}
static bool toolbarDefault() {
    unsigned char variant[]={0x8b,0xbd,0xa0,0x03,0,0,0x45,0x31,0xf6,0xe9,0,0,0,0,0x90};
    int variantRel=0x1d53977-(0x1d5381a+14);memcpy(variant+10,&variantRel,4);
    if (!patch(0x1d5381a,variant,sizeof(variant))) return false;
    unsigned char ret=0xc3;
    if (!patch(0x1d56050,&ret,1)) return false;
    // Omit two subscriptions to absent account-service task executors.
    unsigned char ctor[]={0x48,0x8b,0xbd,0x68,0x04,0,0,0xe9,0,0,0,0};
    int rel=0x1d60efe-(0x1d60a53+sizeof(ctor));memcpy(ctor+8,&rel,4);
    if (!patch(0x1d60a53,ctor,sizeof(ctor))) return false;
    unsigned char hint[]={0x31,0xc0,0xe9,0,0,0,0};
    rel=0x4281a30-(0x4281a11+sizeof(hint));memcpy(hint+3,&rel,4);
    if (!patch(0x4281a11,hint,sizeof(hint))) return false;
    // Completion telemetry requires the main client's absent reporter.
    unsigned char nops[]={0x90,0x90,0x90,0x90,0x90};return patch(0x1d6bdcf,nops,sizeof(nops));
}

static BOOL CALLBACK ownWindow(HWND hwnd,LPARAM value) {
    DWORD pid=0;GetWindowThreadProcessId(hwnd,&pid);
    if (pid!=GetCurrentProcessId() || !IsWindowVisible(hwnd)) return TRUE;
    RECT rect={};GetWindowRect(hwnd,&rect);wchar_t cls[160]={};GetClassNameW(hwnd,cls,160);
    char narrow[400]={};WideCharToMultiByte(CP_UTF8,0,cls,-1,narrow,sizeof(narrow),NULL,NULL);
    printf("visible_own_window=%p class=%s rect=%ld,%ld,%ld,%ld\n",hwnd,narrow,rect.left,rect.top,rect.right,rect.bottom);
    ++*(int*)value;return TRUE;
}
static void evidence(void* shot) {
    uintptr_t offsets[]={0xe8,0x108};
    for (uintptr_t offset: offsets) {
        void* pixmap=(char*)shot+offset;
        int width=fn<int(*)(void*)>(0x5304c0)(pixmap);
        int height=fn<int(*)(void*)>(0x5304b0)(pixmap);
        printf("pixmap_offset=%llx width=%d height=%d\n",(unsigned long long)offset,width,height);
    }
    // Inspect aggregate properties of the captured QImage; do not save pixels.
    alignas(16) unsigned char qimage[64]={};
    fn<void*(*)(void*,void*)>(0x530a20)((char*)shot+0xe8,qimage);
    unsigned char* data=*(unsigned char**)(qimage+0x18);
    if (data) {
        int width=*(int*)(data+4),height=*(int*)(data+8),depth=*(int*)(data+0xc);
        size_t stride=*(size_t*)(data+0x38);unsigned char* pixels=*(unsigned char**)(data+0x28);
        int different=0,samples=0;uint32_t first=0;
        if (depth==32 && width>0 && height>0 && pixels && stride>=(size_t)width*4) {
            first=*(uint32_t*)pixels;
            for (int y=0;y<height;y+=height/16+1)
                for (int x=0;x<width;x+=width/16+1) {
                    ++samples;if (*(uint32_t*)(pixels+y*stride+x*4)!=first) ++different;
                }
        }
        printf("captured_image_width=%d height=%d depth=%d sampled_pixels=%d samples_different_from_first=%d\n",
            width,height,depth,samples,different);
    }
    fn<void(*)(void*)>(0x4fea60)(qimage);
    int windows=0;EnumWindows(ownWindow,(LPARAM)&windows);
    printf("visible_own_window_count=%d\n",windows);fflush(stdout);
}

static LONG CALLBACK traceFault(EXCEPTION_POINTERS* ep) {
    if (ep->ExceptionRecord->ExceptionCode==EXCEPTION_ACCESS_VIOLATION ||
        ep->ExceptionRecord->ExceptionCode==EXCEPTION_ILLEGAL_INSTRUCTION) {
        printf("first_exception=%08lx phase=%s rva=%llx rax=%llx rcx=%llx\n",
            ep->ExceptionRecord->ExceptionCode,phase,
            ep->ContextRecord->Rip-(uintptr_t)image,ep->ContextRecord->Rax,ep->ContextRecord->Rcx);
        fflush(stdout);
    }
    return EXCEPTION_CONTINUE_SEARCH;
}

static int fault(EXCEPTION_POINTERS* ep) {
    printf("exception=%08lx phase=%s address=%p module_rva=%llx\n",
        ep->ExceptionRecord->ExceptionCode,phase,ep->ExceptionRecord->ExceptionAddress,
        (unsigned long long)((uintptr_t)ep->ExceptionRecord->ExceptionAddress-(uintptr_t)image));
    CONTEXT ctx=*ep->ContextRecord;
    for (int i=0;i<24 && ctx.Rip;i++) {
        DWORD64 base=0;
        auto entry=RtlLookupFunctionEntry(ctx.Rip,&base,NULL);
        printf("stack[%d]=%llx module_rva=%llx\n",i,ctx.Rip,ctx.Rip-(uintptr_t)image);
        if (!entry) { ctx.Rip=*(DWORD64*)ctx.Rsp;ctx.Rsp+=8; }
        else {
            PVOID handler=NULL;DWORD64 establisher=0;
            RtlVirtualUnwind(UNW_FLAG_NHANDLER,base,ctx.Rip,entry,&ctx,&handler,&establisher,NULL);
        }
    }
    fflush(stdout);
    return EXCEPTION_EXECUTE_HANDLER;
}

static int run(const wchar_t* dll,const char* mode,int holdSeconds) {
    stage("load-library");
    image=(unsigned char*)LoadLibraryExW(dll,NULL,LOAD_LIBRARY_SEARCH_DLL_LOAD_DIR|LOAD_LIBRARY_SEARCH_DEFAULT_DIRS);
    if (!image) { printf("load_error=%lu\n",GetLastError());return 2; }
    printf("module_base=%p\n",image);fflush(stdout);
    if (!strcmp(mode,"load")) return 0;
    stage("qapplication-constructor");
    void* app=VirtualAlloc(NULL,4096,MEM_RESERVE|MEM_COMMIT,PAGE_READWRITE);
    int argc=1; char arg0[]="WxScreenshotResearchHost";char* argv[]={arg0,NULL};
    fn<void*(*)(void*,int*,char**,int)>(0x6ae470)(app,&argc,argv,0x050f0e);
    printf("qapplication=%p\n",app);fflush(stdout);
    if (!strcmp(mode,"qapp")) return 0;
    bool defaults=strstr(mode,"defaults")!=NULL;
    if (defaults && !redirect(0xbaa880,(void*)emptyFeatureConfig)) return 4;
    if (defaults && !toolbarDefault()) return 4;
    stage("screenshoter-constructor");
    void* shot=VirtualAlloc(NULL,4096,MEM_RESERVE|MEM_COMMIT,PAGE_READWRITE);
    void* emptyString=image+0xb29ab50;
    fn<void*(*)(void*,void*,void*,void*)>(0x1d5ee60)(shot,NULL,NULL,&emptyString);
    printf("screenshoter=%p vtable=%p\n",shot,*(void**)shot);fflush(stdout);
    if (!strcmp(mode,"construct") || !strcmp(mode,"construct-defaults")) return 0;
    stage("screenshoter-start");
    fn<void(*)(void*)>(0x1d71390)(shot);
    stage("start-returned");
    evidence(shot);
    // Bounded event processing for this host; never generates mouse/key input.
    DWORD deadline=GetTickCount()+holdSeconds*1000;
    while ((LONG)(deadline-GetTickCount())>0) {
        MSG msg;
        while (PeekMessageW(&msg,NULL,0,0,PM_REMOVE)) { TranslateMessage(&msg);DispatchMessageW(&msg); }
        if (!fn<int(*)(void*)>(0x5304c0)((char*)shot+0xe8)) break;
        Sleep(10);
    }
    stage("screenshoter-exit");
    evidence(shot);
    if (fn<int(*)(void*)>(0x5304c0)((char*)shot+0xe8)) fn<void(*)(void*)>(0x1d6bb10)(shot);
    MSG finalMsg;while (PeekMessageW(&finalMsg,NULL,0,0,PM_REMOVE)) { TranslateMessage(&finalMsg);DispatchMessageW(&finalMsg); }
    stage("exit-returned");evidence(shot);
    stage("done");
    return 0;
}

int wmain(int argc,wchar_t** argv) {
    AddVectoredExceptionHandler(1,traceFault);
    SetErrorMode(SEM_FAILCRITICALERRORS|SEM_NOGPFAULTERRORBOX|SEM_NOOPENFILEERRORBOX);
    if (argc<3) return 64;
    char mode[32]={};WideCharToMultiByte(CP_UTF8,0,argv[2],-1,mode,sizeof(mode),NULL,NULL);
    if (strcmp(mode,"load") && strcmp(mode,"qapp") && strcmp(mode,"construct") &&
        strcmp(mode,"start") && strcmp(mode,"construct-defaults") && strcmp(mode,"start-defaults")) return 64;
    int holdSeconds=argc>3?_wtoi(argv[3]):2;
    if (holdSeconds<1 || holdSeconds>60) return 64;
    __try { return run(argv[1],mode,holdSeconds); }
    __except(fault(GetExceptionInformation())) { return 3; }
}
