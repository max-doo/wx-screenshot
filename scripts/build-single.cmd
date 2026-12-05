@echo off
setlocal
pushd "%~dp0.."
if not exist artifacts\app\app.ico python scripts\make_app_icon.py
if errorlevel 1 goto failed
if not exist dist\WxScreenshot\WxScreenshotHost.exe goto missing
if not exist dist\WxScreenshot\WxOcr.exe goto missing
if not exist dist\WxScreenshot\WxOcrWorker.exe goto missing
"%WINDIR%\Microsoft.NET\Framework64\v4.0.30319\csc.exe" /nologo /target:winexe /platform:x64 /optimize+ /define:SINGLE_FILE /win32icon:artifacts\app\app.ico /out:dist\WxScreenshot.exe /reference:System.Windows.Forms.dll /reference:System.Drawing.dll /reference:System.Web.Extensions.dll /resource:dist\WxScreenshot\WxScreenshotHost.exe,WxScreenshot.Payload.WxScreenshotHost.exe /resource:dist\WxScreenshot\WxOcr.exe,WxScreenshot.Payload.WxOcr.exe /resource:dist\WxScreenshot\WxOcrWorker.exe,WxScreenshot.Payload.WxOcrWorker.exe /resource:src\compatibility.json,WxScreenshot.Compatibility src\WxScreenshot.cs src\OcrResultWindow.cs src\RuntimeFiles.cs src\CompatibleRuntime.cs
if errorlevel 1 goto failed
popd
exit /b 0
:missing
echo Missing helper executables. Run scripts\build-app.cmd first.
:failed
popd
exit /b 1
