#!/bin/bash

# --- Configuration ---
OLLAMA_MODEL="llama3" # Change this to your preferred Ollama model
LITELLM_PORT=4000
LITELLM_API_BASE="http://localhost:$LITELLM_PORT"

echo "🚀 Starting Claude Code Local Setup..."

# 1. Check for Prerequisites
if ! command -v bun &> /dev/null; then
    echo "❌ Bun is not installed. Please install it first: curl -fsSL https://bun.sh/install | bash"
    exit 1
fi

# 2. Create Missing Configuration Files
if [ ! -f "package.json" ]; then
    echo "📝 Generating missing package.json..."
    cat > package.json <<EOF
{
  "name": "claude-code-local",
  "version": "1.0.0",
  "type": "module",
  "dependencies": {
    "@anthropic-ai/sdk": "^0.27.0",
    "@commander-js/extra-typings": "^12.0.1",
    "@growthbook/growthbook": "^0.30.0",
    "@modelcontextprotocol/sdk": "^0.6.0",
    "axios": "^1.7.2",
    "chalk": "^5.3.0",
    "chokidar": "^3.6.0",
    "commander": "^12.1.0",
    "execa": "^9.3.0",
    "ink": "^4.4.1",
    "lodash-es": "^4.17.21",
    "react": "^18.3.1",
    "zod": "^3.23.8",
    "semver": "^7.6.2",
    "ws": "^8.17.1",
    "picomatch": "^4.0.2",
    "fuse.js": "^7.0.0",
    "lru-cache": "^10.2.2",
    "usehooks-ts": "^3.1.0",
    "strip-ansi": "^7.1.0",
    "wrap-ansi": "^9.0.0",
    "tree-kill": "^1.2.2"
  },
  "devDependencies": {
    "@types/react": "^18.3.3",
    "@types/node": "^20.14.2",
    "typescript": "^5.4.5"
  }
}
EOF
fi

if [ ! -f "tsconfig.json" ]; then
    echo "📝 Generating missing tsconfig.json..."
    cat > tsconfig.json <<EOF
{
  "compilerOptions": {
    "target": "ESNext",
    "module": "ESNext",
    "moduleResolution": "bundler",
    "jsx": "react-jsx",
    "baseUrl": ".",
    "paths": { "src/*": ["src/*"] },
    "strict": true,
    "skipLibCheck": true,
    "allowSyntheticDefaultImports": true,
    "esModuleInterop": true
  },
  "include": ["src/**/*"]
}
EOF
fi

# 3. Install Node Dependencies
echo "📦 Installing project dependencies..."
bun install

# 4. Handle Ollama Bridge (using LiteLLM in a Virtual Env)
if [ ! -d "venv" ]; then
    echo "🐍 Creating Python virtual environment for LiteLLM..."
    python3 -m venv venv
    ./venv/bin/pip install litellm --quiet
fi

# Start LiteLLM in the background
echo "🌉 Starting LiteLLM bridge for Ollama ($OLLAMA_MODEL)..."
nohup ./venv/bin/litellm --model ollama/$OLLAMA_MODEL --port $LITELLM_PORT --drop_params > litellm.log 2>&1 &
LITELLM_PID=$!

# Wait for LiteLLM to be ready
sleep 5

# 5. Run Claude Code
echo "🤖 Launching Claude Code (Local Engine)..."
# We must set CLAUDE_CODE_ENTRYPOINT to 'cli' to enable full TUI features
ANTHROPIC_BASE_URL="$LITELLM_API_BASE" \
ANTHROPIC_API_KEY="ollama-local" \
CLAUDE_CONFIG_DIR="./.claude_local" \
CLAUDE_CODE_ENTRYPOINT="cli" \
bun src/main.tsx

# Cleanup LiteLLM on exit
kill $LITELLM_PID
echo "👋 Session ended."
