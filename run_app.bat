@echo off
chcp 65001 >nul
title 高频金融数据分析 - Streamlit
cd /d "%~dp0"

echo ==========================================
echo   高频金融数据分析应用
echo ==========================================
echo.

where python >nul 2>&1
if errorlevel 1 (
    echo [错误] 未找到 Python。请先安装 Python 3.8+ 并勾选 "Add to PATH"。
    echo 下载: https://www.python.org/downloads/
    pause
    exit /b 1
)

if not exist "venv" (
    echo 首次运行：正在创建虚拟环境...
    python -m venv venv
    if errorlevel 1 (
        echo [错误] 创建虚拟环境失败。
        pause
        exit /b 1
    )
    echo.
)

echo 激活虚拟环境并检查依赖...
call venv\Scripts\activate.bat

pip install -r requirements.txt -q
if errorlevel 1 (
    echo [提示] 若安装失败，请尝试: pip install -r requirements.txt
)

echo.
echo 正在启动应用，浏览器将自动打开...
echo 若未自动打开，请访问: http://localhost:8501
echo 按 Ctrl+C 可停止应用。
echo.

streamlit run app.py

pause
