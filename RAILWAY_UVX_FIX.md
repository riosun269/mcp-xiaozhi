# Railway UVX Installation Fix

## Problem
When installing MCP servers that use `uvx` (like `web-fetch`, `openai-websearch-mcp`, `fetch`), you may encounter this error:

```
Failed to connect: Error: spawn uvx ENOENT
    at ChildProcess._handle.onexit (node:internal/child_process:285:19)
    at onErrorNT (node:internal/child_process:483:16)
    at process.processTicksAndRejections (node:internal/process/task_queues:90:21)
```

This occurs because `uvx` (the uv package runner) is not installed in the Railway deployment environment.

## Solution

This repository now includes a `nixpacks.toml` configuration file that automatically installs `uv` (which includes `uvx`) during the Railway build process.

### What was added:

1. **nixpacks.toml** - Nixpacks configuration for Railway that:
   - Installs Node.js 22, Python 3.12, and curl
   - Downloads and installs `uv` using the official installer
   - Adds `uv` to the PATH for all build and runtime phases
   - Builds the backend and frontend
   - Starts the application with `uvx` available

2. **Updated Dockerfile** - For Docker deployments:
   - Installs Python 3 and curl
   - Downloads and installs `uv`
   - Adds `uv` to the PATH

## Deployment Steps

### For Railway (Recommended)

1. **Push the changes to your repository:**
   ```bash
   git add nixpacks.toml Dockerfile
   git commit -m "Add uvx support for Railway deployment"
   git push
   ```

2. **Railway will automatically detect the `nixpacks.toml` file and use it for the build.**

3. **Verify the deployment:**
   - Check the build logs in Railway dashboard
   - Look for successful `uv` installation messages
   - Test installing a Python-based MCP server (like `fetch`)

### For Docker Deployment

1. **Build the Docker image:**
   ```bash
   docker build -t xiaozhi-mcphub .
   ```

2. **Run the container:**
   ```bash
   docker run -p 3000:3000 xiaozhi-mcphub
   ```

## Testing the Fix

After deployment, test by installing a Python-based MCP server:

1. Log in to your MCPHub dashboard
2. Go to the "Servers" or "Market" page
3. Try installing one of these servers:
   - `fetch` - Web content fetching
   - `web-fetch` - Advanced web fetching
   - `openai-websearch-mcp` - OpenAI web search

4. The server should install and connect successfully without the `ENOENT` error.

## Supported MCP Server Types

After this fix, your Railway deployment will support:

- **Node.js servers** (using `npx`, `npm`, `node`)
- **Python servers** (using `uvx`, `uv`, `python`)
- **HTTP/SSE servers** (remote connections)
- **OpenAPI servers** (API integrations)

## Troubleshooting

### If you still see the error after deployment:

1. **Check Railway build logs:**
   - Ensure `uv` installation completed successfully
   - Look for any error messages during the setup phase

2. **Verify PATH configuration:**
   - The `nixpacks.toml` should add `$HOME/.cargo/bin` to PATH
   - This is where `uv` and `uvx` are installed

3. **Manual verification:**
   - SSH into your Railway container (if possible)
   - Run `which uvx` to verify it's in the PATH
   - Run `uvx --version` to check the installation

### Common issues:

- **Build timeout:** The first build may take longer due to `uv` installation. This is normal.
- **Python version:** The configuration installs Python 3.12. If you need a different version, modify the `nixPkgs` array in `nixpacks.toml`.

## Additional Configuration

### Custom Python Package Index

If you need to use a custom Python package index (for faster downloads in certain regions):

1. Go to your MCPHub System Configuration
2. Set the Python Index URL (e.g., `https://pypi.tuna.tsinghua.edu.cn/simple`)
3. The system will automatically use this for `uvx` installations

### Environment Variables

You can also set these environment variables in Railway:

- `UV_DEFAULT_INDEX` - Custom Python package index URL
- `UV_CACHE_DIR` - Custom cache directory for uv

## References

- [uv Documentation](https://github.com/astral-sh/uv)
- [Railway Nixpacks Documentation](https://nixpacks.com/)
- [MCP Protocol Documentation](https://modelcontextprotocol.io/)
