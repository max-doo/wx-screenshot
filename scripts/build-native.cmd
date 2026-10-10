@echo off
setlocal
call "C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\VC\Auxiliary\Build\vcvars64.bat" >nul
if errorlevel 1 exit /b 1
pushd "%~dp0.."
if not exist artifacts\native mkdir artifacts\native
cl /nologo /MT /EHsc /O2 /W4 /Zi /Foartifacts\native\NativeHost.obj /Fdartifacts\native\NativeHost.pdb /Feartifacts\native\NativeHost.exe src\NativeHost.cpp /link user32.lib ole32.lib /DEBUG /PDB:artifacts\native\NativeHost-link.pdb
set taskExit=%errorlevel%
popd
exit /b %taskExit%
