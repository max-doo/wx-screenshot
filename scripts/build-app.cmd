@echo off
setlocal
call "C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\VC\Auxiliary\Build\vcvars64.bat" >nul
if errorlevel 1 exit /b 1
pushd "%~dp0.."
if not exist dist\WxScreenshot mkdir dist\WxScreenshot
if not exist artifacts\app mkdir artifacts\app
python scripts\make_app_icon.py
if errorlevel 1 goto failed
cl /nologo /MT /EHsc /O2 /W4 /Foartifacts\app\WxScreenshotHost.obj /Fedist\WxScreenshot\WxScreenshotHost.exe src\NativeHost.cpp /link user32.lib ole32.lib /SUBSYSTEM:WINDOWS /ENTRY:wmainCRTStartup
if errorlevel 1 goto failed
"%WINDIR%\Microsoft.NET\Framework64\v4.0.30319\csc.exe" /nologo /target:winexe /platform:x64 /optimize+ /win32icon:artifacts\app\app.ico /out:dist\WxScreenshot\WxScreenshot.exe /reference:System.Windows.Forms.dll /reference:System.Drawing.dll /reference:System.Web.Extensions.dll /resource:src\compatibility.json,WxScreenshot.Compatibility src\WxScreenshot.cs src\OcrResultWindow.cs src\RuntimeFiles.cs src\CompatibleRuntime.cs
if errorlevel 1 goto failed
call scripts\build-app-ocr.cmd
if errorlevel 1 goto failed
call scripts\build-single.cmd
if errorlevel 1 goto failed
copy /y USAGE.md dist\WxScreenshot\使用说明.md >nul
if errorlevel 1 goto failed
popd
exit /b 0
:failed
popd
exit /b 1
