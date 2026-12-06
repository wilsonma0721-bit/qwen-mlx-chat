# Qwen2.5-7B 本地微调 Web 聊天控制台

基于 Apple Silicon (MLX) 运行的 Qwen2.5-7B-Instruct-4bit 微调模型与极简 Web 聊天界面。

## 快速启动（仅限 Apple Silicon Mac）

1. 克隆仓库：git clone https://github.com/wilsonma0721-bit/qwen-mlx-chat.git && cd qwen-mlx-chat
2. 安装依赖：python3 -m venv .venv && source .venv/bin/activate && pip install -r requirements.txt
3. 启动服务：chmod +x serve.sh && ./serve.sh
