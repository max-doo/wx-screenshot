// Calls the actual production integration against our own painted scroll fixture.
// No mouse/keyboard input or control of other applications.
#define wmain nativeHostMain
#include "../../src/NativeHost.cpp"
#undef wmain
#pragma comment(lib,"gdi32.lib")
static int scrollY;
static uint32_t fixturePixel(int x,int y) {
    // Non-periodic textured blocks provide OpenCV features at every scroll position.
    uint32_t seed=(uint32_t)(x/5)*374761393u+(uint32_t)(y/5)*668265263u;
    seed=(seed^(seed>>13))*1274126177u;seed^=seed>>16;
    return 0xff000000u|(seed&0xffffffu);
}
static LRESULT CALLBACK fixtureWindow(HWND hwnd,UINT msg,WPARAM wp,LPARAM lp) {
    if(msg==WM_PAINT) {
        PAINTSTRUCT paint;HDC dc=BeginPaint(hwnd,&paint);
        static uint32_t pixels[480][640];
        for(int y=0;y<480;++y) for(int x=0;x<640;++x) pixels[y][x]=fixturePixel(x,y+scrollY);
        BITMAPINFO info={};info.bmiHeader.biSize=40;info.bmiHeader.biWidth=640;
        info.bmiHeader.biHeight=-480;info.bmiHeader.biPlanes=1;info.bmiHeader.biBitCount=32;
        SetDIBitsToDevice(dc,0,0,640,480,0,0,0,480,pixels,&info,DIB_RGB_COLORS);
        EndPaint(hwnd,&paint);return 0;
    }
    return DefWindowProcW(hwnd,msg,wp,lp);
}
static void logSize(const char* label) {
    void* result=(char*)longShot+0xe0;
    printf("%s=%d,%d\n",label,fn<int(*)(void*)>(0x5304c0)(result),fn<int(*)(void*)>(0x5304b0)(result));fflush(stdout);
    fn<void(*)(void*)>(0x254fd0)(image+0xbbaa848);
    alignas(16) unsigned char qi[64]={};
    void* latest=*(void**)(image+0xbbaa860);
    fn<void*(*)(void*,void*)>(0x530a20)(latest,qi);
    fn<void(*)(void*)>(0x254f70)(image+0xbbaa848);
    auto data=*(unsigned char**)(qi+0x18);
    if(data) printf("latest_grab_size=%d,%d first=%08x scroll=%d\n",*(int*)(data+4),*(int*)(data+8),**(uint32_t**)(data+0x28),scrollY);
    fn<void(*)(void*)>(0x4fea60)(qi);
    printf("grab_target=%d,%d,%d,%d stopped=%d cv_stopped=%d\n",
        *(int*)((char*)*(void**)((char*)longShot+0x140)+0x10),*(int*)((char*)*(void**)((char*)longShot+0x140)+0x14),
        *(int*)((char*)*(void**)((char*)longShot+0x140)+0x18),*(int*)((char*)*(void**)((char*)longShot+0x140)+0x1c),
        *(unsigned char*)((char*)*(void**)((char*)longShot+0x140)+0x30),*(unsigned char*)((char*)*(void**)((char*)longShot+0x138)+0x68));fflush(stdout);
}
static int check(const wchar_t* dll,const wchar_t* output,const wchar_t* action) {
    if(clientRunning() || !verifiedDll(dll)) return 20;
    image=(unsigned char*)LoadLibraryExW(dll,NULL,LOAD_LIBRARY_SEARCH_DLL_LOAD_DIR|LOAD_LIBRARY_SEARCH_DEFAULT_DIRS);
    if(!image) return 2;
    void* app=VirtualAlloc(NULL,4096,MEM_RESERVE|MEM_COMMIT,PAGE_READWRITE);
    int count=1;char arg[]="LongCaptureCheck";char* args[]={arg,NULL};
    fn<void*(*)(void*,int*,char**,int)>(0x6ae470)(app,&count,args,0x050f0e);
    if(!redirect(0xbaa880,(void*)emptyFeatureConfig) || !toolbarDefault() || !basicFeaturesOnly()) return 4;
    fn<void(*)()>(0x4277260)();
    WNDCLASSW cls={};cls.lpfnWndProc=fixtureWindow;cls.hInstance=GetModuleHandleW(NULL);cls.lpszClassName=L"WxLongCaptureFixture";
    RegisterClassW(&cls);
    HWND fixture=CreateWindowExW(WS_EX_TOPMOST,cls.lpszClassName,L"Long capture fixture",WS_POPUP|WS_VISIBLE,
        100,100,640,480,NULL,NULL,cls.hInstance,NULL);
    UpdateWindow(fixture);pump(250);
    void* shot=VirtualAlloc(NULL,4096,MEM_RESERVE|MEM_COMMIT,PAGE_READWRITE);
    void* empty=image+0xb29ab50;
    fn<void*(*)(void*,void*,void*,void*)>(0x1d5ee60)(shot,NULL,NULL,&empty);
    fn<void(*)(void*)>(0x1d71390)(shot);pump(150);
    auto selection=*(unsigned char**)((char*)shot+0xa0);
    bool upwards=!wcscmp(action,L"up");
    if(upwards) { scrollY=360;InvalidateRect(fixture,NULL,FALSE);UpdateWindow(fixture); }
    int rectangle[]={739,579,100,100};memcpy(selection+0x180,rectangle,16);
    fn<void(*)(void*,int)>(0x1d39a70)(selection,8);
    auto menu=*(unsigned char**)((char*)shot+0xd0);
    void* button=*(void**)(menu+0x1a8);bool disabled=true;void* properties[]={&disabled};
    fn<void(*)(void*,int,int,void**)>(0x9103e0)(button,1,3,properties);
    printf("long_toolbar_button_disabled=%d\n",disabled);fflush(stdout);
    if(disabled) return 9;
    void* clicked[]={NULL};fn<void(*)(void*,int,int,void**)>(0x9103e0)(button,0,1,clicked);
    if(!longActive) return 5;
    pump(1000);logSize("initial_long_size");
    for(int step=1;step<=3;++step) {
        scrollY=upwards?360-step*120:step*120;InvalidateRect(fixture,NULL,FALSE);UpdateWindow(fixture);
        pump(700);logSize("scrolled_long_size");
    }
    // Inspect the actual native preview image without providing a scroll offset.
    alignas(16) unsigned char qi[64]={};int mismatch=-1,width=0,height=0;
    if(longImage((char*)longShot+0xe0,qi)) {
        auto data=*(unsigned char**)(qi+0x18);width=*(int*)(data+4);height=*(int*)(data+8);
        if(width==640 && height==840) {
            mismatch=0;auto pixels=*(unsigned char**)(data+0x28);size_t stride=*(size_t*)(data+0x38);
            // Native frame borders may overlap the selected edge. Check the interior.
            for(int y=5;y<height-5;++y) for(int x=5;x<width-5;++x)
                if((*(uint32_t*)(pixels+y*stride+x*4)&0xffffff)!=(fixturePixel(x,y)&0xffffff)) ++mismatch;
        }
    }
    fn<void(*)(void*)>(0x4fea60)(qi);
    printf("automatic_scroll_result_width=%d height=%d mismatched_interior_pixels=%d\n",width,height,mismatch);fflush(stdout);
    bool saved=saveLongPixmap((char*)longShot+0xe0,output);
    printf("long_png_saved=%d\n",saved);fflush(stdout);
    if(!wcscmp(action,L"cancel")) closeLong(longShot);
    else { void* longMenu=*(void**)((char*)longShot+0x98);void* args2[]={NULL};
        fn<void(*)(void*,int,int,void**)>(0x8d4a20)(longMenu,0,3,args2); }
    pump(150);
    int windows=0;EnumWindows(ownWindow,(LPARAM)&windows);
    printf("long_active_after_finish=%d long_copied=%d\n",longActive,longCopied);fflush(stdout);
    DestroyWindow(fixture);
    return width==640 && height==840 && mismatch==0 && saved && !longActive?0:8;
}
int wmain(int argc,wchar_t** argv) {
    AddVectoredExceptionHandler(1,traceFault);SetErrorMode(SEM_FAILCRITICALERRORS|SEM_NOGPFAULTERRORBOX);
    if(argc<4) return 64;
    __try { return check(argv[1],argv[2],argv[3]); }
    __except(fault(GetExceptionInformation())) { return 3; }
}
