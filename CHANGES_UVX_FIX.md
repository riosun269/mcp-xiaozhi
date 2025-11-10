# Changes Summary: UVX Support for Railway Deployment

## Issue
Python-based MCP servers (like `fetch`, `web-fetch`, `openai-websearch-mcp`) failed to connect with error:
```
Error: spawn uvx ENOENT
```

This occurred because `uvx` (the uv package runner) was not installed in the Railway deployment environment.

## Solution Implemented

### 1. Created `nixpacks.toml`
**New file:** `/nixpacks.toml`

This Nixpacks configuration file tells Railway how to build and deploy the application with `uv` support:

- **Setup phase:** Installs Node.js 22, Python 3.12, curl, and zlib
- **Install phase:** 
  - Downloads and installs `uv` using the official installer script
  - Adds `uv` to PATH
  - Installs npm dependencies
- **Build phase:**
  - Ensures `uv` is in PATH
  - Builds backend and frontend
- **Start command:** Exports PATH with `uv` and starts the application

### 2. Updated `Dockerfile`
**Modified file:** `/Dockerfile`

Enhanced the Docker image to include `uv` installation:

- Installs Python 3, pip, and curl
- Downloads and installs `uv` using the official installer
- Adds `uv` to PATH via environment variable
- Maintains all existing build steps

### 3. Created Documentation
**New file:** `/RAILWAY_UVX_FIX.md`

Comprehensive guide covering:
- Problem description and error details
- Solution explanation
- Deployment steps for Railway and Docker
- Testing instructions
- Troubleshooting tips
- Configuration options

### 4. Updated README Files
**Modified files:** `/README.md` and `/README.zh.md`

Added troubleshooting section in both English and Chinese:
- Describes the uvx error
- Provides quick solution steps
- Links to detailed documentation

## Files Changed

1. ✅ `nixpacks.toml` - **NEW** - Railway build configuration
2. ✅ `Dockerfile` - **MODIFIED** - Added uv installation
3. ✅ `RAILWAY_UVX_FIX.md` - **NEW** - Detailed fix documentation
4. ✅ `README.md` - **MODIFIED** - Added troubleshooting section
5. ✅ `README.zh.md` - **MODIFIED** - Added troubleshooting section (Chinese)
6. ✅ `CHANGES_UVX_FIX.md` - **NEW** - This summary document

## Deployment Instructions

### For Railway Users:

1. **Commit and push the changes:**
   ```bash
   git add nixpacks.toml Dockerfile RAILWAY_UVX_FIX.md README.md README.zh.md
   git commit -m "Add uvx support for Python MCP servers on Railway"
   git push
   ```

2. **Railway will automatically:**
   - Detect the `nixpacks.toml` file
   - Install `uv` during the build process
   - Deploy with `uvx` available in PATH

3. **Verify the fix:**
   - Check Railway build logs for successful `uv` installation
   - Test installing a Python MCP server from the Market
   - Confirm no `ENOENT` errors

### For Docker Users:

1. **Rebuild the image:**
   ```bash
   docker build -t xiaozhi-mcphub .
   ```

2. **Run the container:**
   ```bash
   docker run -d -p 3000:3000 \
     -e DATABASE_URL="your-database-url" \
     xiaozhi-mcphub
   ```

## Testing

After deployment, test by installing these Python-based MCP servers:

1. **fetch** - Basic web content fetching
   ```json
   {
     "name": "fetch",
     "command": "uvx",
     "args": ["mcp-server-fetch"]
   }
   ```

2. **web-fetch** - Advanced web fetching with browser capabilities
   ```json
   {
     "name": "web-fetch",
     "command": "uvx",
     "args": ["web-fetch-mcp"]
   }
   ```

3. **openai-websearch-mcp** - OpenAI-powered web search
   ```json
   {
     "name": "openai-websearch",
     "command": "uvx",
     "args": ["openai-websearch-mcp"]
   }
   ```

All should install and connect successfully without errors.

## Technical Details

### Why Nixpacks?

Railway uses Nixpacks as its default builder. By providing a `nixpacks.toml` file, we can:
- Control exactly what gets installed
- Ensure consistent builds
- Add custom dependencies like `uv`
- Configure the build and runtime environment

### Why uv?

`uv` is a fast Python package installer and resolver written in Rust:
- Much faster than pip
- Includes `uvx` for running Python applications
- Widely used in the Python MCP ecosystem
- Official installer makes it easy to deploy

### PATH Configuration

The key to making `uvx` work is ensuring it's in the PATH:
- `uv` installs to `$HOME/.cargo/bin`
- We add this to PATH in all phases (install, build, start)
- The start command explicitly exports PATH before running the app

## Backward Compatibility

✅ These changes are **fully backward compatible**:
- Existing Node.js-based MCP servers continue to work
- HTTP/SSE servers are unaffected
- No changes to the application code
- Only adds new capabilities for Python servers

## Future Improvements

Potential enhancements:
- Add support for other Python package managers (pip, poetry)
- Cache `uv` installations to speed up builds
- Add health checks for `uvx` availability
- Provide UI feedback when `uvx` is not available

## Support

If you encounter issues:
1. Check the [RAILWAY_UVX_FIX.md](RAILWAY_UVX_FIX.md) guide
2. Review Railway build logs
3. Open an issue on GitHub with:
   - Error messages
   - Build logs
   - Deployment platform (Railway/Docker/other)

## References

- [uv Documentation](https://github.com/astral-sh/uv)
- [Nixpacks Documentation](https://nixpacks.com/)
- [Railway Documentation](https://docs.railway.app/)
- [MCP Protocol](https://modelcontextprotocol.io/)
