# 微信截图助手

**日常使用入口：双击项目根目录 `StartScreenshot.cmd`，或直接运行单文件版 `dist/WxScreenshot.exe`。** 只需复制这一个 EXE，免安装；首次运行自动释放三个辅助程序到 `%LOCALAPPDATA%\WxScreenshot\runtime`。微信截图和 OCR 组件直接使用本机安装目录中的兼容文件，不复制组件；会搜索所有已安装版本，避免新版未适配时遮蔽仍然可用的旧版。原四文件便携包保留在 `dist/WxScreenshot/`。程序常驻托盘，默认监听 Alt+A；微信主体退出后调用原生截图，微信运行时交给微信处理。右键可以切换开机自启和修改快捷键，没有配置页。支持基础截图和本地 OCR：框选后点击工具栏“文字识别”，可在独立窗口编辑、复制结果。运行不需要 Python 或编译环境。详细操作见 [USAGE.md](USAGE.md)，组件选择和维护边界见 [COMPATIBILITY.md](COMPATIBILITY.md)。

左键单击托盘即可截图。组件现在提前在后台校验和加载，收到请求后才创建截图对象并捕获屏幕。本机测量的准备完成后请求到窗口证据约为 130–162 毫秒，待命宿主额外占用约 23 MB 内存；刚启动或上一张截图刚结束时仍可能需要等待准备完成。测量边界见验证报告。

当前构建包含单实例、后台预热、独立截图和 OCR 进程、无 60 秒限制的交互模式、退出清理、微信运行状态检查、已安装兼容组件的发现与选择，以及执行前的完整 DLL 哈希校验。未适配高级入口仍屏蔽调用，部分原生图标仍会显示。源码为 `src/WxScreenshot.cs`、`src/OcrResultWindow.cs`、`src/RuntimeFiles.cs`、`src/CompatibleRuntime.cs` 和 `src/NativeHost.cpp`，适配文件清单为 `src/compatibility.json`。使用 `scripts/build-app.cmd` 编译便携包及单文件版；已有辅助程序时可用 `scripts/build-single.cmd` 单独重新打包。验证记录见 [APP_VALIDATION.md](APP_VALIDATION.md)，OCR 桥接参考来源见 [OCR_REFERENCE.md](OCR_REFERENCE.md)。

## 原生组件研究记录

本项目记录 Windows 微信 4.x 的本机验证结果，当前截图宿主适配 **4.1.15.53**。**用户已实测确认基础截图、绘图和粘贴到画图可用。** 矩形、椭圆、箭头、画笔、普通马赛克及撤销已通过原生调用验证。8096 OCR 插件在无微信主体、无传入登录会话、识别工作进程常规网络套接字受限时正确识别中文和英文数字，并已接入托盘版工具栏和结果窗口；原生长截图已接入，支持滚动拼接、复制和 PNG 保存。

最新功能与登录、联网依赖见 [FEATURE_VERIFICATION.md](FEATURE_VERIFICATION.md)，总体可行性见 [FEASIBILITY.md](FEASIBILITY.md)，私有入口和宿主内临时适配见 [REVERSE_RESEARCH.md](REVERSE_RESEARCH.md)。`NativeHost.exe` 是锁定版本的截图研究宿主；`PlatformProbe.exe` 是没有截图后端的平台探针。

## 手动试用

退出微信后，双击项目根目录的 `TryNativeScreenshot.cmd` 可运行旧研究入口。截图界面最多保留 60 秒，可尝试框选、标注、复制和 Esc 取消。它会自动寻找安装目录中的最新版本，并检查完整 DLL 哈希；遇到未适配的更新会显示错误并停止。此入口用于研究复验，日常使用请启动上方托盘程序。

此前“点击后没有截图”的原因是微信退出时安装版本从 4.1.13.65 更新为 4.1.15.53，旧 DLL 被移除，旧脚本仍指向旧路径。启动入口已修正，宿主已按新版本重新定位；失败也会写入本次日志，并返回非零退出码。

本轮针对“没有工具栏、无法保留到剪贴板”的修复补齐了原生截图样式初始化，避免框选完成时访问不存在的账号服务，并在宿主退出前固化剪贴板图像。程序内集成验证创建了原生编辑菜单和 17 个按钮，矩形标注使输出中的 1,760 个像素变化；宿主退出后读回完整的 320×240 位图。该验证没有生成鼠标或键盘输入，不能替代真实交互逐项验收。

## 产物

| 文件 | 用途 |
| --- | --- |
| `artifacts/weixin-audit.json` | 安装组件、PE 导出表、截图相关字符串和核心文件 SHA-256 |
| `artifacts/platform-probe.json` | 热键占用、被动监听安装/移除、自启临时项写入/读回/清理结果 |
| `artifacts/tray-smoke.json` | 托盘与菜单创建、自动退出结果；不包含视觉验收 |
| `artifacts/PlatformProbe.exe` | 使用系统 .NET Framework 编译的平台探针 |
| `artifacts/native/NativeHost.exe` | 加载当前 4.x 截图代码的独立研究宿主 |
| `artifacts/native/start-defaults-result.json` | 手动入口最近一次运行结果（含异常或剪贴板证据） |
| `artifacts/native/edit-defaults-result.json` | 选区、原生矩形标注、复制及宿主退出后的剪贴板读回证据 |
| `TryNativeScreenshot.cmd` | 微信退出后手动试用截图宿主，最多保留 60 秒 |

编辑后完成流程曾因统计上报崩溃，现已省略完成函数中的全部五处上报调用。用户随后确认截图和粘贴到画图通过。当前托盘版已将 OCR 按钮接入独立识别路径；旧研究入口仍保留原来的行为；长截图已接入当前托盘版。

2026 年 10 月 10 日已将微信原生长截图接入托盘版，支持滚动拼接、预览、复制、保存 PNG 和取消。通过自身滚动测试窗口验证自动位移识别、向上/向下拼接及输出图片，宿主退出后的剪贴板位图可完整读取。真实鼠标操作、动态网页及多显示器缩放仍待实测；长图编辑入口暂未适配。详见 [长截图验证](LONG_SCREENSHOT_RESEARCH.md)。

## 重跑

在项目目录的 PowerShell 中执行：

```powershell
# Python 环境需要 pefile、psutil；本机验证环境已具备。
python .\scripts\probe_weixin.py
.\scripts\build.ps1

Start-Process .\artifacts\PlatformProbe.exe -ArgumentList '--probe' -WindowStyle Hidden -Wait
Start-Process .\artifacts\PlatformProbe.exe -ArgumentList '--tray-smoke' -WindowStyle Hidden -Wait
```

`--probe` 临时测试 Alt+A 和 Ctrl+Alt+Shift+F11 的注册，并立即释放成功获得的热键；不会生成按键。它也会写入一个唯一命名的当前用户 Run 临时值，读回后在 `finally` 中删除。请在正常登录的桌面会话中运行。

`--tray-smoke` 显示托盘探针约三秒后自动退出。默认执行不会启用开机自启。为了单独查看托盘菜单，可以手动运行 `--tray`，然后通过菜单退出。菜单中的“开机自启”只针对这个**没有截图能力的平台探针**；若手动勾选，取消勾选即可清除它的 `WxScreenshotPlatformProbe` Run 值。

静态审计不执行微信 DLL。原生宿主会在自己的进程内执行微信 DLL，并初始化原生截图样式并临时适配十二处服务依赖；运行器先验证 DLL 哈希，不匹配则拒绝执行。实验没有关闭、启动或注入现有微信，没有修改安装文件。平台探针不会持久注册全局热键。
