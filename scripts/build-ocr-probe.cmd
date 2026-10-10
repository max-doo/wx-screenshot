@echo off
setlocal
call "C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\VC\Auxiliary\Build\vcvars64.bat" >nul
if errorlevel 1 exit /b 1
pushd "%~dp0.."
if not exist artifacts\ocr mkdir artifacts\ocr
python scripts\prepare_ocr_probe.py
if errorlevel 1 goto done
cl /nologo /MT /EHsc /O2 /W4 /Feartifacts\ocr\OcrWorkerProbe.exe /Foartifacts\ocr\OcrWorkerProbe.obj src\OcrWorkerProbe.cpp
if errorlevel 1 goto done
pushd artifacts\ocr
cl /nologo /MD /EHsc /std:c++20 /O2 /DUNICODE /D_UNICODE /D_CRT_SECURE_NO_WARNINGS /DEXPORTED_API= /I..\references\wechat-ocr\vs.proj /I..\references\wechat-ocr\src /I..\references\wechat-ocr\spt /FeOcrProbe.exe ..\..\src\OcrProbeMain.cpp wechatocr-probe.cpp ..\references\wechat-ocr\src\mojocall.cpp ..\references\wechat-ocr\src\api.cpp ..\references\wechat-ocr\src\ocr_common.pb.cc ..\references\wechat-ocr\src\ocr_wx3.pb.cc ..\references\wechat-ocr\src\ocr_wx4.pb.cc /link ..\references\wechat-ocr\spt\x64\libprotobuf-lite.lib
set taskExit=%errorlevel%
popd
popd
exit /b %taskExit%
:done
set taskExit=%errorlevel%
popd
exit /b %taskExit%
