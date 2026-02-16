# 高频金融数据分析应用

## 应用概述

这是一个基于Streamlit的高频金融数据分析Web应用，专门用于分析比特币等加密货币的高频行情数据。应用可以计算收益率和波动率，生成详细的描述性统计报告和可视化图表。

## 功能特性

### 1. 数据上传与处理
- 支持上传CSV格式的高频金融数据
- 自动识别价格列和时间戳
- 提供示例数据供测试使用
- 支持大文件处理

### 2. 收益率计算
- 支持对数收益率和简单收益率计算
- 自动处理缺失值和异常值
- 提供完整的描述性统计（均值、标准差、偏度、峰度等）
- Jarque-Bera正态性检验

### 3. 波动率分析
- 计算已实现波动率（Realized Volatility）
- 支持不同时间窗口（1分钟、5分钟、15分钟、1小时、1天）
- 可选年化处理
- 波动率聚类现象分析

### 4. 可视化图表
- 价格走势图（含移动平均线）
- 收益率时间序列和分布图
- 波动率时间序列和分布图
- 自相关函数（ACF）分析
- QQ图正态性检验
- 波动率聚类现象可视化

### 5. 风险指标
- Value at Risk (VaR) - 95%和99%置信水平
- Expected Shortfall (CVaR)
- Sharpe Ratio（假设无风险利率为0）

### 6. 报告生成
- 自动生成详细的分析报告
- 包含主要发现和结论
- 支持报告下载（TXT格式）

## 安装与运行

### 环境要求
- Python 3.8+
- 依赖包见 `requirements.txt`

### 安装步骤

1. 克隆或下载项目文件
2. 安装依赖包：
   ```bash
   pip install -r requirements.txt
   ```

3. 运行应用：
   ```bash
   streamlit run app.py
   ```

4. 在浏览器中打开显示的URL（通常是 http://localhost:8501）

### 使用虚拟环境（推荐）

```bash
# 创建虚拟环境
python -m venv venv

# 激活虚拟环境
# Linux/Mac:
source venv/bin/activate
# Windows:
venv\Scripts\activate

# 安装依赖
pip install -r requirements.txt

# 运行应用
streamlit run app.py
```

## 如何分享给他人使用

Streamlit 应用需要 Python 环境运行，无法像单个 HTML 文件那样双击即用。以下方式可以让其他人**更方便**地使用你的应用。

### 方式一：部署到网上（推荐，对方零安装）

把应用部署到云端，分享**一个链接**即可，对方用浏览器打开就能用，无需安装 Python 或任何依赖。

**GitHub 与“能打开的链接”的关系**  
- **GitHub** 只负责存放代码，本身不会运行你的 Streamlit 应用，也不会生成一个“点开就能用”的网页链接。  
- 要得到**可分享的在线链接**，需要把代码放到 GitHub 后，再用一个**能运行 Streamlit 的托管服务**从 GitHub 拉取代码并运行。  

**常用托管方式（任选其一即可）：**

- **Streamlit Community Cloud**（免费，与 Streamlit 官方集成）  
  1. 把本应用代码推送到一个 **GitHub 仓库**  
  2. 打开 [share.streamlit.io](https://share.streamlit.io) 并用 GitHub 登录  
  3. 选择该仓库，指定 `app.py` 所在目录（如 `webapp` 或仓库根目录），点击部署  
  4. 完成后会得到一个公开 URL（如 `https://xxx.streamlit.app`），把此链接分享给他人即可  

- **Hugging Face Spaces**（免费）：创建 Space 时选择 Streamlit，上传代码或连接 GitHub，即可获得一个分享链接。  

**小结**：代码放 GitHub，链接靠托管（Streamlit Community Cloud 或 Hugging Face 等）。不必二选一：通常做法是代码在 GitHub，用 Streamlit Community Cloud 连到该仓库并部署，得到链接。

**注意**：确保 `requirements.txt` 与 `app.py` 在同一目录，云端会自动根据 `requirements.txt` 安装依赖。

### 方式二：一键启动脚本（对方已安装 Python 时）

若对方电脑已安装 Python 3.8+，可以让他们用**一条命令或一个脚本**启动应用，无需自己敲 `pip install` 或 `streamlit run`。脚本会按系统自动区分：

- **Windows**：双击 `run_app.bat`  
  - 首次运行会自动创建虚拟环境并安装依赖，然后启动应用  
  - 浏览器通常会自动打开；若未打开，可手动访问 http://localhost:8501  

- **Mac / Linux**：在终端中进入 `webapp` 目录，执行  
  `./run_app.sh`  
  或  
  `bash run_app.sh`  
  - 首次运行同样会自动创建虚拟环境并安装依赖，再启动应用  
  - 若提示“权限不够”，先执行：`chmod +x run_app.sh`  
  - **注意**：`run_app.bat` 仅适用于 Windows；在 Mac 或 Linux 上请使用 `run_app.sh`，不要用 .bat 文件  

**分享时**：将整个 `webapp` 文件夹（含 `app.py`、`requirements.txt`、`run_app.bat`、`run_app.sh`）打包发给对方，并说明：Windows 用 `run_app.bat`，Mac/Linux 用 `run_app.sh`。

### 方式三：打包成单个可执行文件（高级）

使用 **PyInstaller** 等工具，可将 Python + 依赖 + 应用打包成一个 `.exe`（仅 Windows）。对方双击 exe 即可启动本地服务并在浏览器中打开应用，无需安装 Python。

- 步骤相对复杂，需要自行编写 spec 或命令行配置  
- 生成的文件较大（几百 MB 级），且可能被杀毒软件误报  
- 仅适合需要“单文件分发”且接受上述代价的场景  

---

**小结**：若作业要求“方便他人使用”，优先考虑 **方式一（部署到 Streamlit Community Cloud 等）**，分享一个链接；若必须本地运行，则提供 **方式二**：分享整个 `webapp` 文件夹，并说明 Windows 双击 `run_app.bat`、Mac/Linux 在终端执行 `./run_app.sh`，且需先安装 Python。

## 数据格式要求

### 必需列
- **时间戳列**: `Timestamp` 或包含时间信息的列
- **价格列**: `Close` 或包含收盘价/价格的列

### 可选列
- `Open`: 开盘价
- `High`: 最高价
- `Low`: 最低价
- `Volume`: 成交量

### 数据示例
```
Timestamp,Open,High,Low,Close,Volume
1325412060.0,4.58,4.58,4.58,4.58,0.0
1325412120.0,4.58,4.58,4.58,4.58,0.0
1325412180.0,4.58,4.58,4.58,4.58,0.0
```

## 使用指南

### 1. 启动应用
运行 `streamlit run app.py` 后，在浏览器中打开应用。

### 2. 数据上传
- 在左侧边栏选择"上传文件"或"使用示例数据"
- 上传CSV文件或点击"加载示例数据"
- 应用会自动识别数据格式

### 3. 分析设置
- **选择价格列**: 如果数据包含多个价格列，选择要分析的列
- **收益率计算方式**: 选择对数收益率（推荐）或简单收益率
- **波动率计算窗口**: 选择计算波动率的时间窗口
- **年化波动率**: 勾选以将波动率转换为年化值

### 4. 开始分析
点击"开始分析"按钮，应用会自动计算收益率和波动率。

### 5. 查看结果
- **数据预览**: 查看上传数据的基本信息和前几行
- **价格走势**: 查看价格图表和移动平均线
- **收益率分析**: 查看收益率统计和图表
- **波动率分析**: 查看波动率统计和图表
- **分析报告**: 查看完整的分析报告，可下载为TXT文件

## 技术架构

### 主要技术栈
- **Streamlit**: Web应用框架
- **Pandas**: 数据处理和分析
- **NumPy**: 数值计算
- **Plotly**: 交互式可视化
- **SciPy**: 科学计算和统计检验
- **Statsmodels**: 时间序列分析

### 应用结构
```
app.py                    # 主应用文件
requirements.txt          # 依赖包列表
run_app.bat               # Windows 一键启动（双击运行，仅限 Windows）
run_app.sh                # Mac / Linux 一键启动（终端执行 ./run_app.sh）
btcusd_1-min_data.csv     # 示例数据文件（可选）
APP_README.md             # 应用说明文档
```

## 算法说明

### 收益率计算
- **对数收益率**: `r_t = ln(P_t / P_{t-1})`
- **简单收益率**: `r_t = (P_t - P_{t-1}) / P_{t-1}`

### 已实现波动率
- 基于高频收益率的平方和计算
- 支持不同时间窗口的滚动计算
- 年化公式: `σ_annual = σ_window × √(年化因子)`

### 统计检验
- **Jarque-Bera检验**: 检验收益率分布的正态性
- **自相关函数**: 分析时间序列的自相关性
- **QQ图**: 可视化分布与正态分布的差异

## 常见问题

### 1. 数据上传失败
- 检查文件格式是否为CSV
- 确保文件包含必需的价格列
- 检查文件编码（推荐使用UTF-8）

### 2. 计算速度慢
- 对于大数据文件，建议先进行采样或聚合
- 关闭不必要的可视化选项
- 使用较小的波动率计算窗口

### 3. 图表显示异常
- 检查浏览器是否支持WebGL
- 清除浏览器缓存
- 确保Plotly版本兼容

### 4. 依赖包安装失败
- 使用Python 3.8+版本
- 尝试使用清华镜像源：
  ```bash
  pip install -r requirements.txt -i https://pypi.tuna.tsinghua.edu.cn/simple
  ```

## 扩展功能建议

### 未来版本计划
1. **更多数据格式支持**: Excel, JSON, Parquet等
2. **高级模型集成**: GARCH, HAR-RV等波动率预测模型
3. **实时数据接入**: 连接交易所API获取实时数据
4. **多资产分析**: 同时分析多个资产的相关性
5. **回测功能**: 简单的策略回测框架
6. **用户认证**: 多用户支持和数据隔离

### 自定义开发
应用采用模块化设计，易于扩展：
- `calculate_returns()`: 收益率计算模块
- `calculate_realized_volatility()`: 波动率计算模块
- `create_*_chart()`: 可视化模块
- `get_descriptive_stats()`: 统计模块

## 贡献指南

欢迎提交Issue和Pull Request来改进应用：

1. Fork项目仓库
2. 创建功能分支
3. 提交更改
4. 推送到分支
5. 创建Pull Request

## 许可证

本项目基于MIT许可证开源。

## 联系方式

如有问题或建议，请通过以下方式联系：
- 提交GitHub Issue
- 查看项目文档

---

**注意**: 本应用仅供教育和研究使用，不构成投资建议。金融市场投资有风险，请谨慎决策。