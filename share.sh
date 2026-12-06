#!/bin/bash
pkill -f "mlx_lm.server" 2>/dev/null
pkill -f "cloudflared" 2>/dev/null

source .venv/bin/activate
mlx_lm.server --model ./models/qwen2.5-7b-4bit --adapter-path ./adapters --port 8080 > /tmp/mlx.log 2>&1 &

rm -f /tmp/cf.log
cloudflared tunnel --url http://localhost:8080 > /tmp/cf.log 2>&1 &

echo "正在等待 Cloudflare 分配完整公网域名（约 3~5 秒）..."
while ! grep -qE 'https://[a-zA-Z0-9-]+\.trycloudflare\.com' /tmp/cf.log; do sleep 1; done
URL=$(grep -oE 'https://[a-zA-Z0-9-]+\.trycloudflare\.com' /tmp/cf.log | head -n 1)
echo "成功拿到公网域名: $URL"

python3 -c "import re; s=open('index.html').read(); s=re.sub(r'(https?://[^\"'\'' ]+)?/v1/chat/completions', '$URL/v1/chat/completions', s); open('index.html','w').write(s)"
echo "网页内已修复为: $(grep -oE 'https://[^"'\'' ]+/v1/chat/completions' index.html | head -n 1)"
git add index.html && git commit -m "fix: 修复公网接口地址" && git push

echo "=========================================="
echo "推送成功！等 30 秒后用手机打开："
echo "https://wilsonma0721-bit.github.io/qwen-mlx-chat/"
echo "=========================================="
wait
