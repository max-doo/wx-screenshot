@echo off
setlocal
pushd "%~dp0.."
if not exist artifacts\ocr mkdir artifacts\ocr
python scripts\prepare_ocr_probe.py
if errorlevel 1 goto failed
cl /nologo /MT /EHsc /O2 /W4 /Fedist\WxScreenshot\WxOcrWorker.exe /Foartifacts\ocr\WxOcrWorker.obj src\OcrWorkerProbe.cpp /link /SUBSYSTEM:WINDOWS /ENTRY:wmainCRTStartup
if errorlevel 1 goto failed
pushd artifacts\ocr
cl /nologo /MD /EHsc /std:c++20 /O2 /DUNICODE /D_UNICODE /D_CRT_SECURE_NO_WARNINGS /DEXPORTED_API= /I..\references\wechat-ocr\vs.proj /I..\references\wechat-ocr\src /I..\references\wechat-ocr\spt /Fe..\..\dist\WxScreenshot\WxOcr.exe ..\..\src\OcrProbeMain.cpp wechatocr-probe.cpp ..\references\wechat-ocr\src\mojocall.cpp ..\references\wechat-ocr\src\api.cpp ..\references\wechat-ocr\src\ocr_common.pb.cc ..\references\wechat-ocr\src\ocr_wx3.pb.cc ..\references\wechat-ocr\src\ocr_wx4.pb.cc /link ..\references\wechat-ocr\spt\x64\libprotobuf-lite.lib /SUBSYSTEM:WINDOWS /ENTRY:wmainCRTStartup
set taskExit=%errorlevel%
popd
popd
exit /b %taskExit%
:failed
popd
exit /b 1
