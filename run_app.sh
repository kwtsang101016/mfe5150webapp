#!/bin/bash
# 高频金融数据分析应用启动脚本（适用于 Mac / Linux）
# 使用：在终端执行 ./run_app.sh 或 bash run_app.sh

set -e
cd "$(dirname "$0")"

echo "=========================================="
echo "  高频金融数据分析应用"
echo "=========================================="
echo ""

# 优先使用 python3
if command -v python3 &>/dev/null; then
    PY=python3
elif command -v python &>/dev/null; then
    PY=python
else
    echo "[错误] 未找到 Python。请先安装 Python 3.8+。"
    echo "  Mac: brew install python3  或从 https://www.python.org/downloads/ 安装"
    exit 1
fi

echo "使用: $PY $($PY --version 2>&1)"
echo ""

# 创建虚拟环境（首次运行）
if [ ! -d "venv" ]; then
    echo "首次运行：正在创建虚拟环境..."
    $PY -m venv venv
    echo ""
fi

# 激活虚拟环境并安装依赖、启动应用
source venv/bin/activate

echo "检查并安装依赖..."
pip install -r requirements.txt -q

echo ""
echo "正在启动应用。若未自动打开，请访问: http://localhost:8501"
echo "按 Ctrl+C 停止应用"
echo ""

streamlit run app.py
