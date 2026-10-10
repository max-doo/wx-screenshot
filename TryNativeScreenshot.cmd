@echo off
setlocal
cd /d "%~dp0"
chcp 65001 >nul
set PYTHONUTF8=1
echo Weixin native screenshot research prototype (verified build: 4.1.15.53).
echo Exit Weixin from its tray first. The host closes after 60 seconds.
python scripts\run_native_probe.py start-defaults --hold-seconds 60 --require-client-closed
set "taskExit=%errorlevel%"
echo.
if "%taskExit%"=="0" (
    echo Host finished. Manual selection/editing/clipboard acceptance is still needed.
) else (
    echo Screenshot failed. Exit code: %taskExit%. See the error above.
)
echo Log: %~dp0artifacts\native\start-defaults-result.json
echo Press any key to close this window.
pause >nul
exit /b %taskExit%
