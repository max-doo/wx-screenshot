# 微信原生长截图接入与验证

验证日期：2026 年 10 月 10 日。当前适配微信 4.1.15.53 和本机 WeChatOcr 8096 插件，两者均校验完整 SHA-256。功能已接入 `dist/WxScreenshot`，日常通过 `StartScreenshot.cmd` 启动。

## 当前功能

框选滚动内容后点击原生长截图按钮，手动滚动选区内的页面，微信原生组件自动获取画面、识别滚动距离并拼接，原生预览随结果更新。支持复制长图、保存 PNG，以及关闭或 Esc 取消。普通截图结束后，宿主会继续处理长截图消息，直到完成、取消、助手退出或检测到微信主体运行。

当前没有接入原生长图编辑器，其入口已隐藏；可复制或保存后在画图中编辑。普通截图的直接保存按钮仍未适配。缺少已适配插件时会提示组件不可用，并保留普通截图界面。

## 根因与实现

原长截图入口先访问微信服务单例，独立宿主无法取得。现在保留原生工具栏按钮的信号连接，改为从当前选区取得矩形和屏幕图片，结束并隐藏普通截图遮罩，然后直接构造并启动 `weshot::LongScreenShoter`。双向拖拽的选区坐标先归一化。系统版本比较使用 `RtlGetVersion` 的实际结果，省略依赖主程序的事件订阅与完成统计。

原生长截图使用 `GrabWorker`、`OpenCVWorker`、`SpliceWorker` 完成连续取图、位移识别和拼接。位移算法 `GetMergeOffsetInner` 实际位于 8096 OCR 插件的 `wxocr.dll`。仅构造长截图窗口时，独立宿主没有取得插件路径，算法函数为空，结果会停留在第一帧；助手现在在点击长截图时校验并加载该插件，再交给原生工作线程调用。该加载不影响普通截图的预热路径。

长图完成后从原生结果 QPixmap 导出完整位图，直接写入 Windows 剪贴板，避免依赖宿主退出后的延迟渲染。保存使用系统文件对话框和本地 PNG 编码；取消保存对话框可返回长截图。结束时保留原生工作线程的停止、等待与资源清理，并隐藏本进程的截图窗口。修改仅作用于自己的宿主内存，不改微信安装文件、不注入微信进程。

实现文件：`src/NativeLongCapture.h`、`src/NativeHost.cpp`、`src/WxScreenshot.cs`。

## 定向验证

测试程序 `artifacts/long-capture/CheckLongCapture.cpp` 直接编译包含生产宿主代码。它创建自己的 640×480 测试窗口，通过自身绘制方法改变内容位置，未生成鼠标或键盘输入，也未操控其他应用。测试读取原生长截图按钮的禁用属性，确认框选后可用，再通过该按钮自身的 Qt 信号进入实际处理路径。测试包含反向拖拽选区。

| 检查 | 结果 | 证据 |
| --- | --- | --- |
| 向下滚动三次 | 自动识别位移，预览依次为 640×600、640×720、640×840 | `artifacts/long-capture/copy-check.json` |
| 向上滚动三次 | 自动识别位移并向上拼接，最终 640×840 | `artifacts/long-capture/up-check.json` |
| 图像正确性 | 长图内部像素全部与已知测试内容一致，未直接向算法提供位移 | 上述两个记录 |
| 剪贴板持久性 | 宿主退出后，Windows 可读取完整 640×840 位图，实际读回 840 行 | 上述两个记录 |
| PNG 编码 | 生成长图 PNG，保存函数返回成功 | `copy-result.png`、`up-result.png` |
| 取消 | 原生线程退出，长截图状态结束，没有写入复制结果，也没有残留可见 Qt 截图窗口 | `artifacts/long-capture/cancel-check.json` |
| 微信主体 | 测试前后均无主体进程，没有传入登录会话 | 上述记录 |

这些测试覆盖了真实屏幕取图和原生自动位移算法，滚动内容由测试窗口自己的绘制方法改变。尚未进行真实鼠标滚轮、保存对话框交互、多显示器/混合缩放、固定页头及动态网页验收。不能把测试窗口通过扩展为所有网页、应用和显示器配置均已通过。

## 复查方法

在已初始化 Visual Studio C++ x64 的终端中编译：

```cmd
cl /nologo /MT /EHsc /O2 /W4 /Foartifacts\long-capture\CheckLongCapture.obj /Feartifacts\long-capture\CheckLongCapture.exe artifacts\long-capture\CheckLongCapture.cpp /link user32.lib ole32.lib /SUBSYSTEM:WINDOWS /ENTRY:wmainCRTStartup
```

退出微信主体后运行测试 EXE，三个参数依次为已适配 Weixin.dll 绝对路径、输出 PNG 绝对路径和 `copy` / `up` / `cancel`。测试会短暂显示自己的窗口及截图遮罩；复制测试会覆盖剪贴板图片。测试需在可见的本机桌面会话运行。

此前已知位移的拼接实验保留在 `LongProbe.cpp` 与 `native-proof.json` 中；它们属于前期可行性证据，不能替代当前自动滚动验证。
