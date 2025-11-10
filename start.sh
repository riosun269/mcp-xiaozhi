#!/bin/bash
set -e

echo "=== MCPHub Startup Script ==="

# Detect home directory
if [ -z "$HOME" ]; then
  export HOME=/root
fi

echo "HOME: $HOME"

# Add common uv/uvx installation paths to PATH
export PATH="$HOME/.cargo/bin:$HOME/.local/bin:/usr/local/bin:/opt/homebrew/bin:$PATH"

echo "PATH: $PATH"

# Verify uvx is available
echo "Checking for uvx..."
if command -v uvx &> /dev/null; then
  echo "✓ uvx found at: $(which uvx)"
  uvx --version
else
  echo "✗ uvx not found in PATH"
  echo "Searching for uvx..."
  find $HOME -name uvx 2>/dev/null || echo "uvx binary not found"
fi

# Verify uv is available
echo "Checking for uv..."
if command -v uv &> /dev/null; then
  echo "✓ uv found at: $(which uv)"
  uv --version
else
  echo "✗ uv not found in PATH"
fi

# Check Python
echo "Checking Python..."
python3 --version || echo "Python not found"

# Check Node
echo "Checking Node..."
node --version

echo "=== Starting MCPHub ==="
exec node dist/index.js
