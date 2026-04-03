#!/bin/bash

set -e

echo "=== Claude Code CLI 启动脚本 ==="

# 检查 Bun 是否安装
if ! command -v bun &> /dev/null; then
    echo "错误: 未安装 Bun 运行时"
    echo "请访问 https://bun.sh 安装 Bun"
    exit 1
fi

echo "Bun 已安装: $(bun --version)"

# 检查是否存在 package.json
if [ ! -f "package.json" ]; then
    echo "创建 package.json 文件..."
    cat > package.json << 'EOF'
{
  "name": "claude-code-cli",
  "version": "1.0.0",
  "description": "Claude Code CLI - AI 编程助手",
  "main": "main.tsx",
  "scripts": {
    "start": "bun main.tsx",
    "dev": "bun --watch main.tsx",
    "build": "bun build main.tsx --outfile=claude --target=bun"
  },
  "dependencies": {
    "@commander-js/extra-typings": "^12.1.0",
    "chalk": "^4.1.2",
    "lodash-es": "^4.17.21",
    "react": "^18.2.0"
  },
  "devDependencies": {
    "@types/lodash-es": "^4.17.7",
    "@types/react": "^18.2.0",
    "typescript": "^5.0.0"
  }
}
EOF
    echo "package.json 创建完成"
fi

# 安装依赖
echo "安装依赖..."
bun install

# 构建项目
echo "构建项目..."
bun run build

# 运行项目
echo "启动 Claude Code CLI..."
echo "=================================="
./claude
