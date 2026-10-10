#define WIN32_LEAN_AND_MEAN
#include <winsock2.h>
#include <windows.h>
#include <shellapi.h>
#include <stdio.h>
#include <string>
#pragma comment(lib,"ws2_32.lib")
#pragma comment(lib,"shell32.lib")

// Research worker for wxocr.dll only. It never loads the core Weixin.dll.
static volatile LONG deniedSockets;
static SOCKET WSAAPI denySocket() {
    InterlockedIncrement(&deniedSockets);
    WSASetLastError(WSAENETDOWN);
    return INVALID_SOCKET;
}
static bool blockSocketCreation() {
    auto ws=GetModuleHandleW(L"ws2_32.dll");
    for (auto name: {"socket","WSASocketW","WSASocketA"}) {
        auto address=(unsigned char*)GetProcAddress(ws,name);
        DWORD old=0;
        if (!address || !VirtualProtect(address,12,PAGE_EXECUTE_READWRITE,&old)) return false;
        unsigned char jump[12]={0x48,0xb8};
        auto target=&denySocket;memcpy(jump+2,&target,8);jump[10]=0xff;jump[11]=0xe0;
        memcpy(address,jump,12);FlushInstructionCache(GetCurrentProcess(),address,12);
        DWORD ignored;VirtualProtect(address,12,old,&ignored);
    }
    WSADATA data;WSAStartup(MAKEWORD(2,2),&data);
    bool blocked=socket(AF_INET,SOCK_STREAM,IPPROTO_TCP)==INVALID_SOCKET &&
        WSASocketW(AF_INET,SOCK_STREAM,IPPROTO_TCP,NULL,0,0)==INVALID_SOCKET &&
        WSASocketA(AF_INET6,SOCK_DGRAM,IPPROTO_UDP,NULL,0,0)==INVALID_SOCKET;
    printf("ocr_worker_socket_block_selftest=%d\n",blocked);fflush(stdout);
    deniedSockets=0;
    return blocked;
}
int wmain() {
    SetErrorMode(SEM_FAILCRITICALERRORS|SEM_NOGPFAULTERRORBOX|SEM_NOOPENFILEERRORBOX);
    int argc=0;auto argv=CommandLineToArgvW(GetCommandLineW(),&argc);
    std::wstring folder;
    for (int i=1;i<argc;++i) if (wcsncmp(argv[i],L"--app-path=",11)==0) folder=argv[i]+11;
    LocalFree(argv);
    if (folder.empty()) return 64;
    if (!blockSocketCreation()) return 65;
    auto path=folder+L"\\wxocr.dll";
    auto module=LoadLibraryExW(path.c_str(),NULL,LOAD_LIBRARY_SEARCH_DLL_LOAD_DIR|LOAD_LIBRARY_SEARCH_DEFAULT_DIRS);
    if (!module) { printf("ocr_worker_load_error=%lu\n",GetLastError());return 66; }
    auto entry=(int(*)())GetProcAddress(module,"WeChatMain");
    bool coreLoaded=GetModuleHandleW(L"Weixin.dll")!=NULL;
    printf("ocr_worker_core_weixin_loaded=%d\n",coreLoaded);fflush(stdout);
    if (!entry) return 67;
    if (coreLoaded) return 68;
    // A GUI child launched through Mojo does not always inherit stdout. Report
    // the completed guard checks through the caller's private job directory.
    wchar_t statusFile[MAX_PATH]={};
    if (GetEnvironmentVariableW(L"WX_OCR_STATUS_FILE",statusFile,MAX_PATH)) {
        HANDLE file=CreateFileW(statusFile,GENERIC_WRITE,0,NULL,CREATE_NEW,FILE_ATTRIBUTE_NORMAL,NULL);
        if (file==INVALID_HANDLE_VALUE) return 69;
        const char status[]="socket_block_selftest=1\ncore_absent=1\n";DWORD written=0;
        bool ok=WriteFile(file,status,sizeof(status)-1,&written,NULL) && written==sizeof(status)-1;
        CloseHandle(file);if (!ok) return 69;
    }
    // This similarly named export belongs to the OCR plugin, not Weixin.dll.
    int result=entry();
    printf("ocr_worker_result=%d denied_socket_attempts=%ld\n",result,deniedSockets);fflush(stdout);
    return result;
}
