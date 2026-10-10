#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <stdio.h>
#include <string>
extern "C" bool wechat_ocr(const wchar_t*,const wchar_t*,const char*,void(*)(const char*));
extern "C" void stop_ocr();
static void result(const char* text) { printf("ocr_result=%s\n",text);fflush(stdout); }
int wmain(int argc,wchar_t** argv) {
    if (argc!=4) return 64;
    SetErrorMode(SEM_FAILCRITICALERRORS|SEM_NOGPFAULTERRORBOX|SEM_NOOPENFILEERRORBOX);
    wchar_t gateName[128]={};
    if (GetEnvironmentVariableW(L"WX_OCR_START_EVENT",gateName,128)) {
        HANDLE gate=OpenEventW(SYNCHRONIZE,FALSE,gateName);
        if (!gate) return 65;
        DWORD wait=WaitForSingleObject(gate,30000);CloseHandle(gate);
        if (wait!=WAIT_OBJECT_0) return 65;
    }
    int size=WideCharToMultiByte(CP_UTF8,0,argv[3],-1,NULL,0,NULL,NULL);
    std::string path(size,'\0');WideCharToMultiByte(CP_UTF8,0,argv[3],-1,path.data(),size,NULL,NULL);
    bool ok=wechat_ocr(argv[1],argv[2],path.c_str(),result);
    printf("ocr_call_success=%d\n",ok);fflush(stdout);
    stop_ocr();
    return ok?0:2;
}
