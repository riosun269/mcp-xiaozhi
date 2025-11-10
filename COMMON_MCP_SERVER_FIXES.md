# Common MCP Server Fixes

## Servers That Are Failing

If you're seeing "Connection closed" errors, the server is starting but crashing immediately. Here are common fixes:

## 1. web-fetch

**Package name:** Likely `mcp-server-fetch` or `web-fetch-mcp`

**Common issues:**
- Missing browser dependencies (Chromium, etc.)
- Needs headless browser support

**Fix for Railway:**
Add to `nixpacks.toml`:
```toml
[phases.setup]
nixPkgs = ["nodejs_22", "python312", "curl", "gcc", "git", "openssl", "pkg-config", "chromium"]
```

**Alternative:** Use the simpler `fetch` server instead:
```json
{
  "name": "fetch",
  "command": "uvx",
  "args": ["mcp-server-fetch"]
}
```

## 2. goodnews

**Package name:** Unknown - need to verify

**Possible commands:**
- `uvx mcp-server-goodnews`
- `uvx goodnews-mcp`

**Common issues:**
- Might need API keys
- Might need specific Python version

**To debug:**
1. Check Railway logs for stderr output
2. Try running locally: `uvx goodnews-mcp --help`

## 3. youtube

**Package name:** Likely `mcp-server-youtube` or similar

**Common issues:**
- **REQUIRES YouTube API Key** (most likely cause!)

**Fix:**
Add environment variable:
```json
{
  "name": "youtube",
  "command": "uvx",
  "args": ["mcp-server-youtube"],
  "env": {
    "YOUTUBE_API_KEY": "your-youtube-api-key-here"
  }
}
```

**Get YouTube API Key:**
1. Go to https://console.cloud.google.com/
2. Create a new project
3. Enable YouTube Data API v3
4. Create credentials (API Key)
5. Add the key to your server config

## Debugging Steps

### Step 1: Check Railway Logs

Look for these lines in Railway logs:
```
[server-name] Starting server with command: uvx package-name
[server-name] [stderr] <-- THE ERROR IS HERE
[server-name] Process exited with code X
```

### Step 2: Test Locally

```bash
# Install uv if not already installed
curl -LsSf https://astral.sh/uv/install.sh | sh
export PATH="$HOME/.local/bin:$PATH"

# Test the server
uvx mcp-server-fetch --help
uvx web-fetch-mcp --help
uvx goodnews-mcp --help
uvx mcp-server-youtube --help
```

### Step 3: Check Package Names

The package names might be wrong. Common variations:
- `mcp-server-fetch` vs `fetch-mcp`
- `mcp-server-youtube` vs `youtube-mcp`
- `mcp-server-goodnews` vs `goodnews-mcp`

### Step 4: Check for Missing Dependencies

Some servers need additional system packages:

**For browser-based servers (web-fetch, playwright):**
```toml
nixPkgs = ["chromium", "firefox", "webkit"]
```

**For video/audio servers (youtube):**
```toml
nixPkgs = ["ffmpeg", "libvpx", "libopus"]
```

## Quick Fixes

### Fix 1: Disable Failing Servers

Temporarily disable the failing servers:
1. Go to MCPHub dashboard
2. Click "Servers"
3. Click "Edit" on the failing server
4. Uncheck "Enabled"
5. Click "Save"

### Fix 2: Use Alternative Servers

Instead of `web-fetch`, use:
- `fetch` (simpler, no browser needed)
- `axios-mcp` (HTTP requests only)

Instead of `youtube`, use:
- `google-search-mcp` (with YouTube results)
- Direct API calls via OpenAPI server

### Fix 3: Check Package Exists

Some packages might not exist or have different names. Search for them:
- https://pypi.org/search/?q=mcp-server
- https://github.com/search?q=mcp+server

## Most Likely Issues

Based on your errors:

1. **youtube** - Missing `YOUTUBE_API_KEY` environment variable (99% sure)
2. **web-fetch** - Missing browser dependencies or wrong package name
3. **goodnews** - Unknown package or needs configuration

## Next Steps

1. **Share the Railway logs** - Look for `[stderr]` output
2. **Verify package names** - What exact args are you using?
3. **Check for API keys** - Do any servers need authentication?

## Working Servers

These should work without issues:
- ✅ `fetch` - `uvx mcp-server-fetch`
- ✅ `openai-websearch-mcp` - `uvx openai-websearch-mcp` (with OPENAI_API_KEY)
- ✅ `playwright` - `npx @playwright/mcp@latest` (Node.js, not Python)

## Railway Log Commands

To see detailed logs in Railway:
1. Go to Railway Dashboard
2. Click on your service
3. Click "Logs" tab
4. Filter by time when you tried to connect the server
5. Look for lines starting with `[server-name]`
