param(
    [Parameter(Mandatory=$true)][string]$CompatibleCore,
    [Parameter(Mandatory=$true)][string]$UnknownCore,
    [Parameter(Mandatory=$true)][string]$OcrPlugin
)
$ErrorActionPreference = 'Stop'
$taskRoot = Split-Path -Parent $PSScriptRoot
$taskOutput = Join-Path $taskRoot 'artifacts\app'
New-Item -ItemType Directory -Path $taskOutput -Force | Out-Null
$taskCompiler = Join-Path $env:WINDIR 'Microsoft.NET\Framework64\v4.0.30319\csc.exe'
$taskExe = Join-Path $taskOutput 'CompatibilityChecks.exe'
$taskManifest = Join-Path $taskRoot 'src\compatibility.json'
$taskSources = @('tests\CompatibilityChecks.cs', 'src\WxScreenshot.cs', 'src\OcrResultWindow.cs',
    'src\RuntimeFiles.cs', 'src\CompatibleRuntime.cs') | ForEach-Object { Join-Path $taskRoot $_ }
& $taskCompiler /nologo /target:exe /platform:x64 /optimize+ /main:CompatibilityChecks "/out:$taskExe" `
    /reference:System.Windows.Forms.dll /reference:System.Drawing.dll /reference:System.Web.Extensions.dll `
    "/resource:$taskManifest,WxScreenshot.Compatibility" $taskSources
if ($LASTEXITCODE -ne 0) { throw 'Compatibility check compilation failed.' }
& $taskExe $CompatibleCore $UnknownCore $OcrPlugin `
    (Join-Path $taskRoot 'dist\WxScreenshot\WxScreenshotHost.exe') (Join-Path $taskOutput 'compatibility-regression.json')
if ($LASTEXITCODE -ne 0) { throw 'Compatibility regression failed. See artifacts/app/compatibility-regression.json.' }
