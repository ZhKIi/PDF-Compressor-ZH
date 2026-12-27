# PDF 压缩器（汉化版）

针对扫描件、OCR 双层 PDF 的本地 PDF 压缩工具。**非官方汉化版**，基于 [Yash2301/pdf-compressor](https://github.com/Yash2301/pdf-compressor) **v1.0.0**，仅汉化界面与提示文字，压缩算法和参数与原版完全一致。

全部处理在本机离线完成，不上传文件、不需要账号。

## 主要特点

- **智能（保留文字）** 模式：只替换页面中的图片对象，保留已有的 OCR 隐形文字层、书签与页码，压缩后依然可以 `Ctrl+F` 搜索、复制文字。
- **极限压缩（仅图片，丢失文字）** 模式：把每页重绘成一张 JPEG，体积最小，但会失去可搜索文字（不建议用于 OCR 书）。
- 若压缩后反而变大，会自动保留原文件大小，不会写回更大的文件。
- 支持批量添加多个 PDF / 整个文件夹。

## 压缩档位

| 档位 | 目标分辨率 | JPEG 质量 | 适用场景 |
|---|---|---|---|
| 低（最佳画质） | 200 dpi | 80 | 首选：小字、彩色标题、表格框线清晰 |
| 中（推荐） | 150 dpi | 65 | 平衡档，日常阅读 |
| 高（最小文件） | 110 dpi | 50 | 手机翻阅 |
| 极限 | 80 dpi | 40 | 只求能传输，清晰度损失明显 |

## 使用建议（OCR 扫描书）

1. 先复制原 PDF 副本再操作，不要直接处理原件。
2. 档位选 **低（最佳画质）**，模式保持 **智能（保留文字）**，**不勾选**「转为灰度」（保留原书彩色标题与框线）。
3. 「保存到」留空时，会在原文件同目录生成 `原文件名_compressed.pdf`，不会覆盖原文件。
4. 压缩完成后按 `Ctrl+F` 搜一个罪名，能定位并高亮即说明 OCR 文字层完好。

## 下载与校验

在 [Releases](../../releases) 下载 `PDFCompressor-ZH.exe`（单文件绿色版，无需安装）。

v1.0.0-zh.1 版 SHA-256：

```
92B58DAA8306E65F90FF05E19ED58E8F338D9E5E4F61783F5DC1A70459ECFBC9
```

Windows 可能弹出 SmartScreen「Windows 已保护你的电脑」提示：因开源作者未购买代码签名证书，点「更多信息 → 仍要运行」即可；请从本仓库 Releases 页面下载并核对校验值。

## 从源码自行构建

需要 Python 3.10+（须包含 `tkinter`，python.org 官方安装包自带）：

```bat
python -m venv .venv
call .venv\Scripts\activate
pip install -r requirements.txt
pyinstaller --noconfirm --onefile --windowed --name PDFCompressor_zh app.py
```

产物在 `dist\PDFCompressor_zh.exe`。Windows 可双击 `build_exe.bat` 一键构建。

## 许可证与致谢

- 原项目：Yash2301/pdf-compressor（v1.0.0），采用 **GNU AGPL-3.0**，完整许可证见 [LICENSE](LICENSE)。
- 本汉化版同样以 **GNU AGPL-3.0** 发布，改动说明见 [NOTICE.md](NOTICE.md)。
- 依赖：PyMuPDF、Pillow、PyInstaller，版权归各自作者所有。
