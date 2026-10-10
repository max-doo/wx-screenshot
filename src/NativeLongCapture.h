// Exact-version integration; loaded only after NativeHost verifies the DLL hash.
#include <commdlg.h>
#pragma comment(lib,"comdlg32.lib")
static void* longShot;
static bool longActive;
static bool longCopied;
static bool ensureLongAlgorithm() {
    if (*(void**)(image+0xbbce500)) return true;
    wchar_t path[32768]={};
    if (!GetEnvironmentVariableW(L"WX_SCREENSHOT_OCR_DLL",path,32768)) {
        wchar_t root[MAX_PATH]={};
        if(!GetEnvironmentVariableW(L"APPDATA",root,MAX_PATH)) return false;
        swprintf_s(path,L"%s\\Tencent\\xwechat\\XPlugin\\Plugins\\WeChatOcr\\8096\\extracted\\wxocr.dll",root);
    }
    if(!verifiedDll(path,"bc1e6c3270107d78dec3bc5ce3b1465e7b3d3b7e7813987cca65ae277c4563e4")) return false;
    HMODULE plugin=LoadLibraryExW(path,NULL,LOAD_LIBRARY_SEARCH_DLL_LOAD_DIR|LOAD_LIBRARY_SEARCH_DEFAULT_DIRS);
    FARPROC algorithm=plugin?GetProcAddress(plugin,"GetMergeOffsetInner"):NULL;
    if(!algorithm) { if(plugin) FreeLibrary(plugin);return false; }
    *(FARPROC*)(image+0xbbce500)=algorithm;
    stage("long-offset-algorithm-ready");return true;
}
static BOOL CALLBACK hideCaptureWindow(HWND hwnd,LPARAM) {
    DWORD pid=0;GetWindowThreadProcessId(hwnd,&pid);
    wchar_t cls[80]={};GetClassNameW(hwnd,cls,80);
    if(pid==GetCurrentProcessId() && !wcsncmp(cls,L"Qt",2)) ShowWindow(hwnd,SW_HIDE);
    return TRUE;
}

static bool longImage(void* pixmap,void* qimage) {
    fn<void*(*)(void*,void*)>(0x530a20)(pixmap,qimage);
    auto data=*(unsigned char**)((char*)qimage+0x18);
    if (!data) return false;
    int w=*(int*)(data+4),h=*(int*)(data+8);
    return w>0 && h>0 && *(int*)(data+12)==32 &&
        *(size_t*)(data+0x38)>=(size_t)w*4 && *(size_t*)(data+0x38)<=INT_MAX &&
        (size_t)w*h<=100000000 && *(void**)(data+0x28);
}
static void longError(const wchar_t* message) {
    printf("long_error=operation-failed\n");fflush(stdout);
    MessageBoxW(NULL,message,L"\u957f\u622a\u56fe",MB_OK|MB_ICONWARNING);
}
static bool copyLongPixmap(void* pixmap) {
    alignas(16) unsigned char qi[64]={};
    bool ok=false;
    if (longImage(pixmap,qi)) {
        auto data=*(unsigned char**)(qi+0x18);
        int w=*(int*)(data+4),h=*(int*)(data+8);
        size_t row=(size_t)w*4,bytes=row*h;
        HGLOBAL block=GlobalAlloc(GMEM_MOVEABLE,sizeof(BITMAPINFOHEADER)+bytes);
        auto memory=block?(unsigned char*)GlobalLock(block):NULL;
        if (memory) {
            BITMAPINFOHEADER header={};header.biSize=sizeof(header);
            header.biWidth=w;header.biHeight=h;header.biPlanes=1;
            header.biBitCount=32;header.biCompression=BI_RGB;header.biSizeImage=(DWORD)bytes;
            memcpy(memory,&header,sizeof(header));
            auto pixels=*(unsigned char**)(data+0x28);size_t stride=*(size_t*)(data+0x38);
            for(int y=0;y<h;++y) memcpy(memory+sizeof(header)+y*row,pixels+(h-1-y)*stride,row);
            GlobalUnlock(block);
            HWND owner=longShot?(HWND)fn<uintptr_t(*)(void*)>(0x5bafc0)(longShot):NULL;
            for(int retry=0;retry<10;++retry) {
                if (OpenClipboard(owner)) {
                    if (EmptyClipboard() && SetClipboardData(CF_DIB,block)) { ok=true;block=NULL; }
                    CloseClipboard();break;
                }
                Sleep(20);
            }
        }
        if (block) GlobalFree(block);
        printf("long_clipboard_copy=%d width=%d height=%d\n",ok,w,h);fflush(stdout);
    }
    fn<void(*)(void*)>(0x4fea60)(qi);return ok;
}
static bool saveLongPixmap(void* pixmap,const wchar_t* path) {
    alignas(16) unsigned char qi[64]={};bool ok=false;
    if (longImage(pixmap,qi)) {
        auto data=*(unsigned char**)(qi+0x18);
        Gdiplus::GdiplusStartupInput input;ULONG_PTR token=0;
        if (Gdiplus::GdiplusStartup(&token,&input,NULL)==Gdiplus::Ok) {
            Gdiplus::Bitmap bitmap(*(int*)(data+4),*(int*)(data+8),(INT)*(size_t*)(data+0x38),
                PixelFormat32bppARGB,*(unsigned char**)(data+0x28));
            const CLSID png={0x557cf406,0x1a04,0x11d3,{0x9a,0x73,0,0,0xf8,0x1e,0xf3,0x2e}};
            ok=bitmap.Save(path,&png,NULL)==Gdiplus::Ok;
            // Bitmap must be destroyed before shutting GDI+ down.
        }
        if(token) Gdiplus::GdiplusShutdown(token);
    }
    fn<void(*)(void*)>(0x4fea60)(qi);return ok;
}
static void finishLong(const char* reason) {
    if (!longActive) return;
    longActive=false;
    // Native completion stops and joins all three workers and schedules deletion.
    // The pointer must not be dereferenced after queued deletion is processed.
    void* object=longShot;longShot=NULL;
    auto setVisible=(void(*)(void*,bool))(*(void***)object)[11];setVisible(object,false);
    fn<void(*)(void*,const char*)>(0x1d45f50)(object,reason);
    EnumWindows(hideCaptureWindow,0);
    stage("long-finished");
}
static void closeLong(void*) { finishLong("close"); }
static void editLong(void*) {
    longError(L"\u957f\u56fe\u7f16\u8f91\u6682\u4e0d\u652f\u6301\uff0c\u53ef\u590d\u5236\u6216\u4fdd\u5b58\u540e\u7f16\u8f91\u3002");
}
static void copyLong(void*) {
    if (!longActive) return;
    if (!copyLongPixmap((char*)longShot+0xe0)) {
        longError(L"\u590d\u5236\u5931\u8d25\uff0c\u8bf7\u91cd\u8bd5\u6216\u4fdd\u5b58\u4e3a\u56fe\u7247\u3002");return;
    }
    longCopied=true;finishLong("copy");
}
static void saveLong(void*) {
    if (!longActive) return;
    alignas(16) unsigned char pixmap[64]={};
    fn<void*(*)(void*,void*)>(0x530090)(pixmap,(char*)longShot+0xe0);
    wchar_t path[32768]=L"LongScreenshot.png";
    OPENFILENAMEW dialog={};dialog.lStructSize=sizeof(dialog);
    dialog.hwndOwner=(HWND)fn<uintptr_t(*)(void*)>(0x5bafc0)(longShot);
    dialog.lpstrFilter=L"PNG (*.png)\0*.png\0\0";dialog.lpstrFile=path;
    dialog.nMaxFile=32768;dialog.lpstrDefExt=L"png";
    dialog.Flags=OFN_OVERWRITEPROMPT|OFN_PATHMUSTEXIST|OFN_NOCHANGEDIR;
    bool chosen=GetSaveFileNameW(&dialog)!=FALSE;
    bool saved=chosen && saveLongPixmap(pixmap,path);
    fn<void(*)(void*)>(0x530300)(pixmap);
    if (saved) { stage("long-image-saved");finishLong("save"); }
    else if(chosen || CommDlgExtendedError()) longError(L"\u4fdd\u5b58\u5931\u8d25\uff0c\u8bf7\u91cd\u8bd5\u3002");
}
static void launchLocalLong(void* pixmap,void* desktop,void* selection) {
    stage("long-local-launch");
    printf("long_selection_rect=%d,%d,%d,%d\n",((int*)selection)[0],((int*)selection)[1],
        ((int*)selection)[2],((int*)selection)[3]);fflush(stdout);
    longShot=fn<void*(*)(size_t)>(0x754641c)(0x168);
    // The native constructor consumes pixmap, as the original dispatcher does.
    fn<void*(*)(void*,void*,void*,void*,void*)>(0x1d3ee20)(longShot,pixmap,desktop,selection,NULL);
    *((unsigned char*)longShot+0x156)=0;
    longActive=true;
    // The original long-image editor starts another client service. Hide its
    // first menu button while retaining native save, cancel and copy controls.
    auto menu=*(unsigned char**)((char*)longShot+0x98);
    auto children=*(unsigned char**)(*((unsigned char**)menu+1)+0x18);
    if (children) for(int n=*(int*)(children+8);n<*(int*)(children+12);++n) {
        void* child=*(void**)(children+16+n*8);
        auto meta=(*(unsigned char* (**)(void*))(*(void***)child))(child);
        auto strings=*(unsigned char**)(meta+8);
        const char* name=(char*)(strings+*(intptr_t*)(strings+16));
        if (!strcmp(name,"mmui::XButton")) {
            auto setVisible=(void(*)(void*,bool))(*(void***)child)[11];setVisible(child,false);break;
        }
    }
    fn<void(*)(void*)>(0x5cbe20)(longShot);
    fn<void(*)(void*)>(0x1d43490)(longShot);
    stage("long-start-returned");
}
static void beginLong(void* shot) {
    if (longActive) return;
    if (!ensureLongAlgorithm()) {
        longError(L"\u65e0\u6cd5\u52a0\u8f7d\u957f\u622a\u56fe\u7ec4\u4ef6\u3002\u9700\u8981\u672c\u673a\u5df2\u9002\u914d\u7684\u5fae\u4fe1 OCR \u63d2\u4ef6\uff088096\uff09\u3002");return;
    }
    auto selection=*(unsigned char**)((char*)shot+0xa0);
    int rectangle[4];memcpy(rectangle,selection+0x180,16);
    if(rectangle[2]<rectangle[0]) { int value=rectangle[0];rectangle[0]=rectangle[2];rectangle[2]=value; }
    if(rectangle[3]<rectangle[1]) { int value=rectangle[1];rectangle[1]=rectangle[3];rectangle[3]=value; }
    if(rectangle[2]-rectangle[0]<3 || rectangle[3]-rectangle[1]<3) return;
    int desktop[4];memcpy(desktop,*(unsigned char**)((char*)shot+0x28)+0x14,16);
    alignas(16) unsigned char pixmap[64]={};
    fn<void*(*)(void*,void*)>(0x530090)(pixmap,(char*)shot+0xe8);
    *(int*)((char*)shot+0x1a4)=10;
    fn<void(*)(void*)>(0x1d6bb10)(shot);
    // The standalone Windows message loop does not run Qt's outer event loop.
    // Hide the old overlay immediately, without waiting for deferred teardown.
    EnumWindows(hideCaptureWindow,0);
    launchLocalLong(pixmap,desktop,rectangle);
}
static bool longCapturePatches() {
    // Supply the actual OS version comparison formerly fetched from client services.
    typedef LONG(WINAPI* VersionFn)(OSVERSIONINFOW*);
    OSVERSIONINFOW os={};os.dwOSVersionInfoSize=sizeof(os);
    auto version=(VersionFn)GetProcAddress(GetModuleHandleW(L"ntdll.dll"),"RtlGetVersion");
    if (!version || version(&os)!=0) return false;
    int compare=os.dwMajorVersion!=10?(os.dwMajorVersion>10?1:-1):
        os.dwMinorVersion?1:os.dwBuildNumber>18363?1:os.dwBuildNumber==18363?0:-1;
    unsigned char code[]={0xbb,0,0,0,0,0xe9,0,0,0,0};memcpy(code+1,&compare,4);
    int rel=0x1d3f074-(0x1d3f04c+sizeof(code));memcpy(code+6,&rel,4);
    if (!patch(0x1d3f04c,code,sizeof(code))) return false;
    rel=0x1d41009-(0x1d40fe4+sizeof(code));memcpy(code+6,&rel,4);
    if (!patch(0x1d40fe4,code,sizeof(code)) || !branch(0x1d3ffbe,0x1d401f8)) return false;
    // Omit completion statistics, retaining native worker stop, join and cleanup.
    unsigned char nops[]={0x90,0x90,0x90,0x90,0x90};
    if (!patch(0x1d463cf,nops,5)) return false;
    if (!redirect(0x1d63200,(void*)beginLong) || !redirect(0x1d41c50,(void*)copyLong) ||
        !redirect(0x1d41720,(void*)saveLong) || !redirect(0x1d41c20,(void*)closeLong) ||
        !redirect(0x1d41d00,(void*)closeLong) || !redirect(0x1d41170,(void*)editLong)) return false;
    printf("long_capture_enabled=1 os_build=%lu\n",os.dwBuildNumber);fflush(stdout);return true;
}
