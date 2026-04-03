#!/bin/bash

echo "🛠 Creating stubs for missing local files..."

create_stub() {
    local file=$1
    local content=$2
    mkdir -p "$(dirname "$file")"
    echo "$content" > "$file"
    echo "✅ Created $file"
}

# --- Fix for global.d.ts in multiple locations ---
create_stub "src/global.d.ts" "// Global types"
create_stub "src/ink/global.d.ts" "// Global types"
create_stub "src/ink/components/global.d.ts" "// Global types"

# --- Missing Local Text/Logic Files ---
create_stub "src/utils/ultraplan/prompt.txt" "Placeholder prompt"
create_stub "src/services/contextCollapse/index.ts" "export default {};"
create_stub "src/ink/devtools.ts" "export default {};"

# --- Missing SDK Entrypoints ---
create_stub "src/entrypoints/sdk/runtimeTypes.ts" "export const runtimeTypes = {};"
create_stub "src/entrypoints/sdk/toolTypes.ts" "export const toolTypes = {};"
create_stub "src/entrypoints/sdk/coreTypes.generated.ts" "export const coreTypes = {};"

# --- Private @ant packages ---
mkdir -p node_modules/@ant/claude-for-chrome-mcp
create_stub "node_modules/@ant/claude-for-chrome-mcp/package.json" '{"name": "@ant/claude-for-chrome-mcp", "version": "1.0.0", "main": "index.js"}'
create_stub "node_modules/@ant/claude-for-chrome-mcp/index.js" "module.exports = { BROWSER_TOOLS: [] };"

# --- Fix for @anthropic-ai/sdk/core ---
mkdir -p node_modules/@anthropic-ai/sdk/core
create_stub "node_modules/@anthropic-ai/sdk/core/index.js" "module.exports = require('../index.js');"

echo "✨ All stubs created! Try 'bun src/main.tsx' again."

# Update this section in your stub_missing_files.sh
create_stub "src/utils/filePersistence/types.ts" "
export const DEFAULT_UPLOAD_CONCURRENCY = 5;
export const FILE_COUNT_LIMIT = 10000;
export const OUTPUTS_SUBDIR = 'outputs';
export const PERSISTENCE_VERSION = 1;
export const STATE_FILENAME = 'state.json';
"
