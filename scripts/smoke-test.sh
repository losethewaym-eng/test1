#!/usr/bin/env bash
set -euo pipefail

printf "[1/4] 检查关键文件...\n"
for f in index.html src/styles.css README.md package.json; do
  test -f "$f"
done

printf "[2/4] 检查页面结构...\n"
rg -q '<section class="hero">' index.html
rg -q 'id="services"' index.html
rg -q 'id="contact"' index.html

printf "[3/4] 检查响应式样式...\n"
rg -q '@media \(max-width: 900px\)' src/styles.css

printf "[4/4] 检查本地启动说明...\n"
rg -q 'python3 -m http.server 8080' README.md

echo "Smoke test passed ✅"
