#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <ole2.h>
#include <stdio.h>
#include <stdint.h>
#include <string.h>
#include <stdlib.h>
#include <tlhelp32.h>
#include <bcrypt.h>
#include <gdiplus.h>
#pragma comment(lib,"bcrypt.lib")
#pragma comment(lib,"gdiplus.lib")

// Research host for the exact SHA-256 checked by run_native_probe.py.
// Never calls WeChatMain, injects another process or edits installation files.
static unsigned char* image;
static const char* phase = "init";
static HANDLE stopEvent;
static HANDLE startEvent;
static wchar_t ocrImage[MAX_PATH];
static bool ocrRequested;
static void stage(const char* name) { phase=name; printf("stage=%s\n",name); fflush(stdout); }
template<class T> T fn(uintptr_t rva) { return reinterpret_cast<T>(image+rva); }
static void handoffOcrForeground() {
    wchar_t owner[32]={};
    if (GetEnvironmentVariableW(L"WX_SCREENSHOT_OWNER_PID",owner,32)) {
        DWORD pid=wcstoul(owner,NULL,10);
        if (pid && pid!=ASFW_ANY) {
            printf("ocr_foreground_handoff=%d\n",AllowSetForegroundWindow(pid)!=FALSE);fflush(stdout);
        }
    }
}

static bool clientRunning() {
    HANDLE snapshot=CreateToolhelp32Snapshot(TH32CS_SNAPPROCESS,0);
    if (snapshot==INVALID_HANDLE_VALUE) return true;
    PROCESSENTRY32W entry={};entry.dwSize=sizeof(entry);bool found=false;
    if (Process32FirstW(snapshot,&entry)) do {
        if (!_wcsicmp(entry.szExeFile,L"Weixin.exe") || !_wcsicmp(entry.szExeFile,L"WeChat.exe")) { found=true;break; }
    } while (Process32NextW(snapshot,&entry));
    CloseHandle(snapshot);return found;
}

static bool verifiedDll(const wchar_t* path) {
    const char expected[]="88eabf78f961e0abe26b397521b05f4ba6cd752727fb9db74a2b3f660b0400f2";
    HANDLE file=CreateFileW(path,GENERIC_READ,FILE_SHARE_READ,NULL,OPEN_EXISTING,FILE_ATTRIBUTE_NORMAL,NULL);
    if (file==INVALID_HANDLE_VALUE) { printf("dll_open_error=%lu\n",GetLastError());return false; }
    BCRYPT_ALG_HANDLE algorithm=NULL;BCRYPT_HASH_HANDLE hash=NULL;
    unsigned char buffer[65536],digest[32];DWORD size=0;bool ok=false;
    if (BCryptOpenAlgorithmProvider(&algorithm,BCRYPT_SHA256_ALGORITHM,NULL,0)>=0 &&
        BCryptCreateHash(algorithm,&hash,NULL,0,NULL,0,0)>=0) {
        ok=true;
        for (;;) {
            if (!ReadFile(file,buffer,sizeof(buffer),&size,NULL)) { ok=false;break; }
            if (!size) break;
            if (BCryptHashData(hash,buffer,size,0)<0) { ok=false;break; }
        }
        if (ok) ok=BCryptFinishHash(hash,digest,sizeof(digest),0)>=0;
    }
    if (hash) BCryptDestroyHash(hash);
    if (algorithm) BCryptCloseAlgorithmProvider(algorithm,0);
    CloseHandle(file);
    if (!ok) return false;
    char actual[65]={};
    for (int n=0;n<32;++n) sprintf_s(actual+n*2,3,"%02x",digest[n]);
    printf("dll_sha256=%s\n",actual);fflush(stdout);
    return !strcmp(actual,expected);
}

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
static bool branch(uintptr_t from,uintptr_t to) {
    unsigned char code[]={0xe9,0,0,0,0};int rel=(int)(to-from-5);
    memcpy(code+1,&rel,4);return patch(from,code,sizeof(code));
}
static bool toolbarDefault() {
    // A completed selection must reach local layout without the account service.
    if (!branch(0x1d68ac5,0x1d68e57) || !branch(0x1d68e60,0x1d691a1)) return false;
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
    // All five completion reports require the main client's absent reporter.
    // Four are conditional on actual toolbar/editing usage; a bare copy misses them.
    unsigned char nops[]={0x90,0x90,0x90,0x90,0x90};
    uintptr_t reports[]={0x1d6bdcf,0x1d6c098,0x1d6c2df,0x1d6c4fd,0x1d6c77f};
    for (uintptr_t report: reports) if (!patch(report,nops,sizeof(nops))) return false;
    return true;
}

static void recognizeSelection(void* shot) {
    if (ocrRequested) return;
    alignas(16) unsigned char pixmap[64]={},qimage[64]={};
    fn<void*(*)(void*,void*)>(0x1d750d0)(shot,pixmap);
    fn<void*(*)(void*,void*)>(0x530a20)(pixmap,qimage);
    auto data=*(unsigned char**)(qimage+0x18);
    bool saved=false;
    Gdiplus::GdiplusStartupInput input;ULONG_PTR token=0;
    if (data && Gdiplus::GdiplusStartup(&token,&input,NULL)==Gdiplus::Ok) {
        int width=*(int*)(data+4),height=*(int*)(data+8),depth=*(int*)(data+12);
        size_t stride=*(size_t*)(data+0x38);auto pixels=*(unsigned char**)(data+0x28);
        if (width>0 && height>0 && depth==32 && pixels && stride>=(size_t)width*4 && stride<=INT_MAX) {
            wchar_t temp[MAX_PATH]={};GUID id;wchar_t guid[40]={};
            if (GetTempPathW(MAX_PATH,temp) && SUCCEEDED(CoCreateGuid(&id)) && StringFromGUID2(id,guid,40)) {
                swprintf_s(ocrImage,L"%socr-%s.png",temp,guid);
                Gdiplus::Bitmap bitmap(width,height,(INT)stride,PixelFormat32bppARGB,pixels);
                const CLSID png={0x557cf406,0x1a04,0x11d3,{0x9a,0x73,0,0,0xf8,0x1e,0xf3,0x2e}};
                saved=bitmap.Save(ocrImage,&png,NULL)==Gdiplus::Ok;
            }
        }
        Gdiplus::GdiplusShutdown(token);
    }
    fn<void(*)(void*)>(0x4fea60)(qimage);fn<void(*)(void*)>(0x530300)(pixmap);
    if (saved) { ocrRequested=true;stage("ocr-selection-saved"); }
    else { ocrImage[0]=0;printf("ocr_error=selection-export-failed\n");fflush(stdout); }
}



static uint32_t fixturePixel(int x,int y) { return 0xff000000u | (((x*13+y*7)&255)<<16) | (((y*11+x/7)&255)<<8) | ((x*3+y*17)&255); }
static bool fillFixture(void* pixmap,int offset) {
    fn<void*(*)(void*,int,int)>(0x52fad0)(pixmap,320,240);
    alignas(16) unsigned char qi[64]={};fn<void*(*)(void*,void*)>(0x530a20)(pixmap,qi);
    auto data=*(unsigned char**)(qi+0x18);if (!data || *(int*)(data+12)!=32) return false;
    auto pixels=*(unsigned char**)(data+0x28);size_t stride=*(size_t*)(data+0x38);
    for(int y=0;y<240;++y) for(int x=0;x<320;++x) *(uint32_t*)(pixels+y*stride+x*4)=fixturePixel(x,y+offset);
    printf("fixture_fill offset=%d first=%08x row180=%08x format=%d\n",offset,*(uint32_t*)pixels,*(uint32_t*)(pixels+180*stride),*(int*)(data+16));fflush(stdout);
    fn<void(*)(void*)>(0x4fea60)(qi);return true;
}
static void nativeSpliceProof(void* screen) {
    stage("native-splice-synthetic");
    alignas(16) unsigned char a[64]={},b[64]={},out[64]={};
    if (!fillFixture(a,0) || !fillFixture(b,180)) { printf("synthetic_pixmap_init_failed=1\n");fflush(stdout);return; }
    alignas(16) unsigned char check[64]={};fn<void*(*)(void*,void*)>(0x530a20)(a,check);
    auto checkdata=*(unsigned char**)(check+0x18);printf("fixture_pixmap_readback=%08x\n",**(uint32_t**)(checkdata+0x28));fflush(stdout);fn<void(*)(void*)>(0x4fea60)(check);
    fn<void*(*)(void*,void*,void*,int,void*)>(0x42756f0)(out,a,b,180,screen);
    alignas(16) unsigned char qi[64]={};fn<void*(*)(void*,void*)>(0x530a20)(out,qi);
    auto data=*(unsigned char**)(qi+0x18);int mismatch=-1,w=0,h=0;
    if(data) {
        w=*(int*)(data+4);h=*(int*)(data+8);
        if(w==320 && h==420 && *(int*)(data+12)==32) {
            mismatch=0;auto pixels=*(unsigned char**)(data+0x28);size_t stride=*(size_t*)(data+0x38);
            printf("splice_first_pixel=%08x expected=%08x format=%d\n",*(uint32_t*)pixels,fixturePixel(0,0),*(int*)(data+16));fflush(stdout);
            for(int y=0;y<h;++y) for(int x=0;x<w;++x) if(*(uint32_t*)(pixels+y*stride+x*4)!=fixturePixel(x,y)) ++mismatch;
        }
    }
    printf("native_splice_fixture_width=%d height=%d expected=320x420 mismatched_pixels=%d input_images=synthetic_known_offset\n",w,h,mismatch);fflush(stdout);
    fn<void(*)(void*)>(0x4fea60)(qi);fn<void(*)(void*)>(0x530300)(out);
}

static void* longShot;
static void launchLocalLong(void* pixmap,void* desktop,void* selection) {
    stage("long-local-launch");
    printf("long_desktop_rect=%d,%d,%d,%d long_selection_rect=%d,%d,%d,%d\n",
        ((int*)desktop)[0],((int*)desktop)[1],((int*)desktop)[2],((int*)desktop)[3],
        ((int*)selection)[0],((int*)selection)[1],((int*)selection)[2],((int*)selection)[3]);fflush(stdout);
    longShot=fn<void*(*)(size_t)>(0x754641c)(0x168);
    fn<void*(*)(void*,void*,void*,void*,void*)>(0x1d3ee20)(longShot,pixmap,desktop,selection,NULL);
    stage("long-constructor-returned");
    *((unsigned char*)longShot+0x156)=0;
    fn<void(*)(void*)>(0x5cbe20)(longShot);
    fn<void(*)(void*)>(0x1d43490)(longShot);
    stage("long-start-returned");
    nativeSpliceProof(fn<void*(*)(void*)>(0x5c0190)(longShot));
    fn<void(*)(void*)>(0x530300)(pixmap);
}

static bool basicFeaturesOnly() {
    // These native commands need services that this host deliberately does not
    // initialize. Ignore them in the usable build instead of crashing on click.
    if (!redirect(0x1d62890,(void*)recognizeSelection)) return false;
    // The service bypass used to skip the OCR enable step as well. Rejoin at
    // that step after selection, then skip the still unsupported QR/translate
    // enables. Preserve the initial disabled state while a selection is made.
    if (!branch(0x1d68ac5,0x1d68e2a) || !branch(0x1d68e39,0x1d68e57)) return false;
    if (!redirect(0x1d42e00,(void*)launchLocalLong)) return false;
    unsigned char version[]={0x31,0xdb,0xe9,0,0,0,0};
    int vr=0x1d3f074-(0x1d3f04c+sizeof(version));memcpy(version+3,&vr,4);
    if (!patch(0x1d3f04c,version,sizeof(version)) || !branch(0x1d3ffbe,0x1d401f8)) return false;
    vr=0x1d41009-(0x1d40fe4+sizeof(version));memcpy(version+3,&vr,4);
    if (!patch(0x1d40fe4,version,sizeof(version))) return false;
    const uintptr_t commands[]={0x1d658e0,0x1d67b90,
        0x1d633d0,0x1d67160,0x1d671f0,0x1d645c0,0x1d61a90,
        0x8d3e80,0x8d3ea0,0x8d3f30}; // emoticons and share signals
    const unsigned char ret=0xc3;
    for (uintptr_t command:commands) if (!patch(command,&ret,1)) return false;
    printf("basic_features_only=1 advanced_commands_blocked=%zu\n",sizeof(commands)/sizeof(commands[0]));
    return true;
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

static void pump(DWORD ms) {
    DWORD deadline=GetTickCount()+ms;
    do {
        MSG msg;while (PeekMessageW(&msg,NULL,0,0,PM_REMOVE)) { TranslateMessage(&msg);DispatchMessageW(&msg); }
        Sleep(10);
    } while ((LONG)(deadline-GetTickCount())>0);
}
static void inspectToolbar(void* object,int depth,int* count) {
    if (!object || depth>5 || *count>=100) return;
    auto meta=(*(unsigned char* (**)(void*))(*(void***)object))(object);
    auto strings=*(unsigned char**)(meta+8);
    const char* name=(char*)(strings+*(intptr_t*)(strings+16));
    if (strstr(name,"Button") || depth==0) {
        ++*count;printf("native_control_class=%s\n",name);
    }
    auto d=*((unsigned char**)object+1);
    auto children=*(unsigned char**)(d+0x18);
    if (!children) return;
    int begin=*(int*)(children+8),end=*(int*)(children+12);
    if (begin<0 || end<begin || end-begin>100) return;
    for (int n=begin;n<end;++n) inspectToolbar(*(void**)(children+16+n*8),depth+1,count);
}
static void* ocrButtonState(void* shot,bool* disabled) {
    auto menu=*(unsigned char**)((char*)shot+0xd0);
    auto button=menu?*(unsigned char**)(menu+0x1a0):NULL;
    if (!button) { printf("ocr_toolbar_button_present=0\n");fflush(stdout);return NULL; }
    // Read the control's real Qt Disabled property, rather than assuming that
    // connecting the OCR handler makes the button clickable.
    *disabled=true;void* arguments[]={disabled};
    fn<void(*)(void*,int,int,void**)>(0x9103e0)(button,1,3,arguments);
    printf("ocr_toolbar_button_present=1 disabled=%d state_flags=%u\n",*disabled,*(unsigned int*)(button+0x270));
    fflush(stdout);return button;
}
static int run(const wchar_t* dll,const char* mode,int holdSeconds,const char* feature,int tool) {
    bool standby=!strcmp(mode,"standby-basic");
    bool interactive=!strcmp(mode,"interactive-basic") || standby;
    bool basic=strstr(mode,"basic")!=NULL;
    if (interactive) mode="start-defaults";
    else if (!strcmp(mode,"copy-basic-defaults")) mode="copy-defaults";
    else if (!strcmp(mode,"edit-basic-defaults")) mode="edit-defaults";
    else if (!strcmp(mode,"feature-basic-defaults")) mode="feature-defaults";
    if (basic && strcmp(mode,"verify-basic") && clientRunning()) { stage("handoff-to-weixin");return 20; }
    if (!verifiedDll(dll)) { stage("unsupported-dll");return 10; }
    if (!strcmp(mode,"verify-basic")) { stage("verified");return 0; }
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
    if (basic && !basicFeaturesOnly()) return 4;
    stage("screenshot-style-initializer");
    fn<void(*)()>(0x4277260)();
    printf("native_toolbar_size=%d,%d\n",*(int*)(image+0xb84cde0),*(int*)(image+0xb84cde4));fflush(stdout);
    if (standby) {
        // The screenshot constructor already captures pixels. Only prewarm
        // QApplication/styles, and defer that constructor until a request.
        int visible=0;EnumWindows(ownWindow,(LPARAM)&visible);
        printf("standby_visible_windows=%d standby_screenshot_constructed=0\n",visible);
        stage("worker-ready");
        HANDLE events[]={stopEvent,startEvent};
        for (;;) {
            DWORD wait=MsgWaitForMultipleObjects(2,events,FALSE,250,QS_ALLINPUT);
            if (wait==WAIT_OBJECT_0) { stage("standby-stopped");return 0; }
            if (wait==WAIT_OBJECT_0+1) { stage("capture-requested");break; }
            if (wait==WAIT_FAILED) return 22;
            MSG message;while (PeekMessageW(&message,NULL,0,0,PM_REMOVE)) {
                TranslateMessage(&message);DispatchMessageW(&message);
            }
            if (clientRunning()) { stage("handoff-to-weixin");return 20; }
        }
    }
    if (basic && clientRunning()) { stage("handoff-to-weixin");return 20; }
    stage("screenshoter-constructor");
    void* shot=VirtualAlloc(NULL,4096,MEM_RESERVE|MEM_COMMIT,PAGE_READWRITE);
    void* emptyString=image+0xb29ab50;
    fn<void*(*)(void*,void*,void*,void*)>(0x1d5ee60)(shot,NULL,NULL,&emptyString);
    printf("screenshoter=%p vtable=%p\n",shot,*(void**)shot);fflush(stdout);
    if (!strcmp(mode,"construct") || !strcmp(mode,"construct-defaults")) return 0;
    stage("screenshoter-start");
    if (basic && clientRunning()) { stage("handoff-to-weixin");return 20; }
    fn<void(*)(void*)>(0x1d71390)(shot);
    stage("start-returned");
    evidence(shot);
    if (!strcmp(mode,"select-defaults") || !strcmp(mode,"copy-defaults") || !strcmp(mode,"edit-defaults") || !strcmp(mode,"feature-defaults")) {
        pump(200);
        stage("selection-handler-integration-probe");
        auto selection=*(unsigned char**)((char*)shot+0xa0);
        int rectangle[]={100,100,419,339};memcpy(selection+0x180,rectangle,sizeof(rectangle));
        fn<void(*)(void*,int)>(0x1d39a70)(selection,8);
        stage("selection-handler-returned");evidence(shot);
        bool ocrDisabled=true;ocrButtonState(shot,&ocrDisabled);
        int controls=0;inspectToolbar(*(void**)((char*)shot+0xd0),0,&controls);
        printf("native_toolbar_controls=%d\n",controls);fflush(stdout);
        printf("render_scene=%p render_view=%p\n",*(void**)((char*)shot+0x158),*(void**)((char*)shot+0x160));fflush(stdout);
        if (!strcmp(mode,"feature-defaults")) {
            uintptr_t action=0;
            struct Feature { const char* name;uintptr_t rva; };
            Feature actions[]={{"ocr",0x1d62890},{"long",0x1d63200},{"save",0x1d658e0},
                {"pin",0x1d67b90},{"translate",0x1d633d0},{"ai",0x1d67160},
                {"aimosaic",0x1d645c0},{"qrcode",0x1d61a90},{"cancel",0x1d6fcb0}};
            for (auto entry:actions) if (!strcmp(feature,entry.name)) action=entry.rva;
            if (!action) return 64;
            printf("native_feature=%s rva=%llx context=%p service=%p\n",feature,
                (unsigned long long)action,*(void**)((char*)shot+0x28),fn<void*(*)()>(0x45d10)());fflush(stdout);
            pump(200);stage("native-feature-probe");
            if (basic && !strcmp(feature,"ocr")) {
                bool disabled=true;void* button=ocrButtonState(shot,&disabled);
                if (!button || disabled) { printf("ocr_toolbar_unavailable=1\n");fflush(stdout);return 9; }
                void* arguments[]={NULL};
                fn<void(*)(void*,int,int,void**)>(0x9103e0)(button,0,1,arguments);
                printf("ocr_toolbar_signal_dispatched=1\n");fflush(stdout);
            } else fn<void(*)(void*)>(action)(shot);
            if (longShot) { pump(1500); int count=0;EnumWindows(ownWindow,(LPARAM)&count); printf("long_visible_window_count=%d\n",count); int longControls=0;inspectToolbar(longShot,0,&longControls); }
            stage("native-feature-returned");evidence(shot);
        }
        if (!strcmp(mode,"copy-defaults") || !strcmp(mode,"edit-defaults")) {
            pump(200);
            alignas(16) unsigned char beforeImage[64]={};
            bool editProbe=!strcmp(mode,"edit-defaults");
            if (editProbe) {
                alignas(16) unsigned char beforePixmap[64]={};
                fn<void*(*)(void*,void*)>(0x1d750d0)(shot,beforePixmap);
                fn<void*(*)(void*,void*)>(0x530a20)(beforePixmap,beforeImage);
                fn<void(*)(void*)>(0x530300)(beforePixmap);
                stage("native-rectangle-probe");
                void* menu=*(void**)((char*)shot+0xd0);
                fn<void(*)(void*,int)>(0x1d521c0)(menu,tool==1024?1:tool);
                double from[]={130,130},to[]={260,220};
                fn<void(*)(void*,void*)>(0x1d73510)(shot,from);
                void* item=*(void**)((char*)shot+0xb0);
                printf("native_rectangle_item=%p\n",item);fflush(stdout);
                if (!item) return 7;
                if (tool==128) {
                    printf("native_text_item_created=1 rendering_not_tested=1\n");fflush(stdout);
                    return 0;
                }
                auto update=(void(*)(void*,void*))(*(void***)item)[11];
                for (int n=1;n<=8;++n) {
                    double point[]={from[0]+(to[0]-from[0])*n/8,from[1]+(to[1]-from[1])*n/8};
                    update(item,point);
                }
                printf("native_tool_id=%d\n",tool);fflush(stdout);
                fn<void(*)(void*)>(0x1d748a0)(shot);pump(200);
                if (tool==1024) {
                    void* arguments[]={NULL};
                    fn<void(*)(void*,int,int,void**)>(0x8d34d0)(menu,0,6,arguments);
                    pump(200);stage("native-undo-returned");
                }
                // Real toolbar interaction increments these editing counters.
                // Exercise its conditional completion-report branches as well.
                *(int*)((char*)shot+0x30)=1;
                *(int*)((char*)shot+0x78)=1;
                printf("native_edit_completion_counters=1,1\n");fflush(stdout);
                stage("native-rectangle-returned");
            }
            stage("native-copy-probe");
            DWORD before=GetClipboardSequenceNumber();
            fn<void(*)(void*)>(0x1d6f7b0)(shot);
            printf("clipboard_sequence_before=%lu after=%lu bitmap=%d dib=%d dibv5=%d\n",before,
                GetClipboardSequenceNumber(),IsClipboardFormatAvailable(CF_BITMAP),
                IsClipboardFormatAvailable(CF_DIB),IsClipboardFormatAvailable(CF_DIBV5));fflush(stdout);
            stage("native-copy-returned");evidence(shot);
            if (editProbe) {
                alignas(16) unsigned char afterImage[64]={};
                fn<void*(*)(void*,void*)>(0x530a20)((char*)shot+0x108,afterImage);
                auto a=*(unsigned char**)(beforeImage+0x18),b=*(unsigned char**)(afterImage+0x18);
                int changed=0;
                if (a && b && *(int*)(a+4)==320 && *(int*)(b+4)==320 &&
                    *(int*)(a+8)==240 && *(int*)(b+8)==240 && *(int*)(a+12)==32 && *(int*)(b+12)==32) {
                    auto ap=*(unsigned char**)(a+0x28),bp=*(unsigned char**)(b+0x28);
                    size_t as=*(size_t*)(a+0x38),bs=*(size_t*)(b+0x38);
                    for (int y=0;y<240;++y) for (int x=0;x<320;++x)
                        if (*(uint32_t*)(ap+y*as+x*4)!=*(uint32_t*)(bp+y*bs+x*4)) ++changed;
                }
                printf("native_rectangle_changed_pixels=%d\n",changed);fflush(stdout);
                fn<void(*)(void*)>(0x4fea60)(beforeImage);fn<void(*)(void*)>(0x4fea60)(afterImage);
                if ((tool==1024 && changed!=0) || (tool!=1024 && !changed)) return 7;
            }
        }
    }
    // Bounded event processing for this host; never generates mouse/key input.
    DWORD deadline=GetTickCount()+holdSeconds*1000;
    DWORD nextClientCheck=GetTickCount();
    while (interactive || (LONG)(deadline-GetTickCount())>0) {
        MSG msg;
        while (PeekMessageW(&msg,NULL,0,0,PM_REMOVE)) { TranslateMessage(&msg);DispatchMessageW(&msg); }
        if (ocrRequested) break;
        if (!fn<int(*)(void*)>(0x5304c0)((char*)shot+0xe8)) break;
        if (interactive && stopEvent && WaitForSingleObject(stopEvent,0)==WAIT_OBJECT_0) { stage("tray-requested-exit");break; }
        if (basic && (LONG)(GetTickCount()-nextClientCheck)>=0) {
            nextClientCheck=GetTickCount()+250;
            if (clientRunning()) { stage("handoff-to-weixin");break; }
        }
        Sleep(10);
    }
    if (ocrRequested) handoffOcrForeground();
    stage("screenshoter-exit");
    evidence(shot);
    if (fn<int(*)(void*)>(0x5304c0)((char*)shot+0xe8)) fn<void(*)(void*)>(0x1d6bb10)(shot);
    MSG finalMsg;while (PeekMessageW(&finalMsg,NULL,0,0,PM_REMOVE)) { TranslateMessage(&finalMsg);DispatchMessageW(&finalMsg); }
    stage("exit-returned");evidence(shot);
    if (*(int*)((char*)shot+0x1a4)==1 && fn<int(*)(void*)>(0x5304c0)((char*)shot+0x108)>0) {
        stage("persist-clipboard");
        HRESULT status=OleFlushClipboard();
        printf("clipboard_flush_hresult=%08lx\n",(unsigned long)status);fflush(stdout);
        if (FAILED(status)) return 6;
    }
    stage("done");
    if (ocrRequested) {
        char path[MAX_PATH*4]={};WideCharToMultiByte(CP_UTF8,0,ocrImage,-1,path,sizeof(path),NULL,NULL);
        printf("ocr_image=%s\n",path);fflush(stdout);
    }
    return 0;
}

int wmain(int argc,wchar_t** argv) {
    AddVectoredExceptionHandler(1,traceFault);
    SetErrorMode(SEM_FAILCRITICALERRORS|SEM_NOGPFAULTERRORBOX|SEM_NOOPENFILEERRORBOX);
    if (argc<3) return 64;
    char mode[32]={};WideCharToMultiByte(CP_UTF8,0,argv[2],-1,mode,sizeof(mode),NULL,NULL);
    if (strcmp(mode,"load") && strcmp(mode,"qapp") && strcmp(mode,"construct") &&
        strcmp(mode,"start") && strcmp(mode,"construct-defaults") && strcmp(mode,"start-defaults") && strcmp(mode,"select-defaults") && strcmp(mode,"copy-defaults") && strcmp(mode,"edit-defaults") && strcmp(mode,"feature-defaults") &&
        strcmp(mode,"interactive-basic") && strcmp(mode,"standby-basic") && strcmp(mode,"copy-basic-defaults") && strcmp(mode,"edit-basic-defaults") && strcmp(mode,"feature-basic-defaults") && strcmp(mode,"verify-basic")) return 64;
    int holdSeconds=argc>3?_wtoi(argv[3]):2;
    bool interactive=!strcmp(mode,"interactive-basic") || !strcmp(mode,"standby-basic");
    if (!interactive && (holdSeconds<1 || holdSeconds>60)) return 64;
    if (interactive) {
        HANDLE singleton=CreateMutexW(NULL,TRUE,L"Local\\WxScreenshot.NativeHost");
        if (!singleton || GetLastError()==ERROR_ALREADY_EXISTS) return 21;
        if (argc>4) {
            stopEvent=OpenEventW(SYNCHRONIZE,FALSE,argv[4]);
            if (!stopEvent) return 22;
        }
        if (!strcmp(mode,"standby-basic")) {
            if (argc<6 || !stopEvent) return 22;
            startEvent=OpenEventW(SYNCHRONIZE,FALSE,argv[5]);
            if (!startEvent) return 22;
        }
    }
    char feature[32]={};if(argc>4) WideCharToMultiByte(CP_UTF8,0,argv[4],-1,feature,sizeof(feature),NULL,NULL);
    int tool=argc>5?_wtoi(argv[5]):1;
    __try { return run(argv[1],mode,holdSeconds,feature,tool); }
    __except(fault(GetExceptionInformation())) { return 3; }
}
