# OCR 桥接参考来源

本机 OCR 桥接使用 [swigger/wechat-ocr](https://github.com/swigger/wechat-ocr) 的 Mojo 调用和 protobuf 协议代码，锁定提交 `e32d4af10d8045f8613078bac2df442662c76b03`。参考源码位于 `artifacts/references/wechat-ocr`，构建使用其 `src`、`spt` 和 Windows 工程头文件。

`scripts/prepare_ocr_probe.py` 只在本地产生的源码副本中替换 OCR 子进程路径，使其启动 `WxOcrWorker.exe`；没有修改识别协议。`src/OcrProbeMain.cpp` 提供单任务桥接入口，`src/OcrWorkerProbe.cpp` 加载本机原版 OCR 插件，限制自己的常规网络套接字创建，并检查没有加载微信核心 DLL。发布版通过 `scripts/build-app-ocr.cmd` 构建为无控制台窗口的两个程序。

发布目录不包含微信核心 DLL、OCR DLL 或模型文件，运行时读取本机已经安装的兼容组件。当前适配 OCR 8096，DLL SHA-256 为 `bc1e6c3270107d78dec3bc5ce3b1465e7b3d3b7e7813987cca65ae277c4563e4`。
