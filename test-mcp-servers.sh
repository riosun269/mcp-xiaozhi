#!/bin/bash

# Script to test MCP server packages
export PATH="$HOME/.local/bin:$HOME/.cargo/bin:$PATH"

echo "=== Testing MCP Server Packages ==="
echo ""

# Known working servers
echo "✅ KNOWN WORKING SERVERS:"
echo ""

echo "1. Testing mcp-server-fetch..."
timeout 3 uvx mcp-server-fetch 2>&1 | head -5
echo ""

echo "2. Testing openai-websearch-mcp..."
timeout 3 uvx openai-websearch-mcp 2>&1 | head -5
echo ""

# Possible variations for web-fetch
echo "❓ TESTING WEB-FETCH VARIATIONS:"
echo ""

for pkg in "web-fetch" "web-fetch-mcp" "mcp-server-web-fetch" "mcp-web-fetch"; do
  echo "Testing: $pkg"
  timeout 2 uvx "$pkg" 2>&1 | grep -E "(not found|Downloading|error)" | head -2
  echo ""
done

# Possible variations for youtube
echo "❓ TESTING YOUTUBE VARIATIONS:"
echo ""

for pkg in "youtube" "mcp-server-youtube" "youtube-mcp" "mcp-youtube"; do
  echo "Testing: $pkg"
  timeout 2 uvx "$pkg" 2>&1 | grep -E "(not found|Downloading|error)" | head -2
  echo ""
done

# Possible variations for goodnews/news
echo "❓ TESTING NEWS/GOODNEWS VARIATIONS:"
echo ""

for pkg in "goodnews" "mcp-server-goodnews" "goodnews-mcp" "mcp-goodnews" "news" "mcp-server-news" "news-mcp"; do
  echo "Testing: $pkg"
  timeout 2 uvx "$pkg" 2>&1 | grep -E "(not found|Downloading|error)" | head -2
  echo ""
done

echo "=== Test Complete ==="
echo ""
echo "Packages that show 'Downloading' are valid!"
echo "Packages that show 'not found' don't exist in PyPI"
