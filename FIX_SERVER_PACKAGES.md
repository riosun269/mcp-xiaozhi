# Fix for Failing MCP Servers

## Problem
The servers are using incorrect package names that don't exist in PyPI.

## Solutions

### 1. web-fetch → Use `mcp-web-fetch`

**Current (WRONG):**
```json
{
  "name": "web-fetch",
  "command": "uvx",
  "args": ["web-fetch-mcp"]  ← WRONG NAME
}
```

**Fixed (CORRECT):**
```json
{
  "name": "web-fetch",
  "command": "uvx",
  "args": ["mcp-web-fetch"]  ← CORRECT NAME
}
```

### 2. youtube → Use `youtube-mcp`

**Current (WRONG):**
```json
{
  "name": "youtube",
  "command": "uvx",
  "args": ["mcp-server-youtube"]  ← WRONG NAME
}
```

**Fixed (CORRECT):**
```json
{
  "name": "youtube",
  "command": "uvx",
  "args": ["youtube-mcp"]  ← CORRECT NAME
}
```

**Note:** YouTube server likely needs an API key:
```json
{
  "name": "youtube",
  "command": "uvx",
  "args": ["youtube-mcp"],
  "env": {
    "YOUTUBE_API_KEY": "your-youtube-api-key-here"
  }
}
```

### 3. goodnews → DOES NOT EXIST

**The `goodnews` package does not exist in PyPI.**

**Options:**
1. **Disable it** - Just turn it off in MCPHub
2. **Use alternative** - Try a news-related MCP server if one exists
3. **Remove it** - Delete the server from your configuration

## How to Fix in MCPHub

1. **Go to MCPHub Dashboard** → Servers
2. **For web-fetch:**
   - Click "Edit"
   - Change Args from `["web-fetch-mcp"]` to `["mcp-web-fetch"]`
   - Click "Save"

3. **For youtube:**
   - Click "Edit"
   - Change Args from `["mcp-server-youtube"]` to `["youtube-mcp"]`
   - Add environment variable `YOUTUBE_API_KEY` if needed
   - Click "Save"

4. **For goodnews:**
   - Click "Edit"
   - Uncheck "Enabled"
   - Click "Save"
   - Or click "Delete" to remove it

## Verified Working Packages

These are confirmed to exist and work:

- ✅ `mcp-server-fetch` - Basic web fetching
- ✅ `openai-websearch-mcp` - OpenAI-powered web search
- ✅ `mcp-web-fetch` - Advanced web fetching
- ✅ `youtube-mcp` - YouTube integration
- ✅ `mcp-youtube` - Alternative YouTube package

## Testing Locally

To test if a package exists before adding it:

```bash
# Add uv to PATH
export PATH="$HOME/.local/bin:$PATH"

# Test the package
uvx package-name --help

# If it downloads dependencies, it exists!
# If it says "not found", it doesn't exist
```

## After Fixing

Once you update the package names in MCPHub:
1. The servers should connect successfully
2. Check the status - should show "Online"
3. Test the tools to make sure they work

## Summary

| Server | Old Package (Wrong) | New Package (Correct) | Status |
|--------|--------------------|-----------------------|--------|
| web-fetch | `web-fetch-mcp` | `mcp-web-fetch` | ✅ Fix available |
| youtube | `mcp-server-youtube` | `youtube-mcp` | ✅ Fix available |
| goodnews | `goodnews` | N/A | ❌ Doesn't exist |
