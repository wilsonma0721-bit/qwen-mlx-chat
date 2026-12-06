#!/bin/bash
set -e
if [ ! -d "./models/qwen2.5-7b-4bit" ]; then
  echo "首次运行，正在下载 Qwen2.5-7B-Instruct-4bit 底座模型..."
  HF_HUB_ENABLE_HF_TRANSFER=0 hf download mlx-community/Qwen2.5-7B-Instruct-4bit --local-dir ./models/qwen2.5-7b-4bit
fi
open index.html
mlx_lm.server --model ./models/qwen2.5-7b-4bit --adapter-path ./adapters --host 0.0.0.0 --port 8080
