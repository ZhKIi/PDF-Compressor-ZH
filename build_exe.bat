@echo off
REM 在 Windows 上构建 PDF 压缩器（汉化版）单文件 EXE。
REM 需要 Python 3.10+（含 tkinter，python.org 官方安装包自带）。
python -m venv .venv
call .venv\Scripts\activate
python -m pip install --upgrade pip
pip install -r requirements.txt
pyinstaller --noconfirm --onefile --windowed --name PDFCompressor_zh app.py
echo.
echo 构建完成：dist\PDFCompressor_zh.exe
pause
