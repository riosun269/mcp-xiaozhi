# Local Testing Guide for MCPHub with UVX Support

## Prerequisites

1. **Node.js 18+** - Check with `node --version`
2. **PostgreSQL with pgvector** - For database
3. **uv/uvx** - For Python MCP servers

## Step 1: Install uv (includes uvx)

```bash
# Install uv
curl -LsSf https://astral.sh/uv/install.sh | sh

# Add to PATH (for current session)
export PATH="$HOME/.local/bin:$PATH"

# Verify installation
uvx --version
```

**Note:** On macOS, uv installs to `$HOME/.local/bin`, not `$HOME/.cargo/bin`.

## Step 2: Set Up PostgreSQL

### Option A: Using Docker (Recommended)

```bash
# Start Docker Desktop first, then run:
docker run -d \
  --name mcphub-postgres \
  -e POSTGRES_USER=xiaozhi \
  -e POSTGRES_PASSWORD=xiaozhi123456 \
  -e POSTGRES_DB=xiaozhi_mcphub \
  -p 5432:5432 \
  pgvector/pgvector:pg16

# Verify it's running
docker ps | grep mcphub-postgres
```

### Option B: Using Homebrew (macOS)

```bash
# Install PostgreSQL
brew install postgresql@16

# Install pgvector
brew install pgvector

# Start PostgreSQL
brew services start postgresql@16

# Create database
createdb xiaozhi_mcphub
```

## Step 3: Configure Environment

Create a `.env` file in the project root:

```bash
cat > .env << 'EOF'
# Database Configuration
DATABASE_URL=postgres://xiaozhi:xiaozhi123456@localhost:5432/xiaozhi_mcphub

# JWT Configuration
JWT_SECRET=local-dev-secret-key-change-in-production

# Application Configuration
NODE_ENV=development
BASE_PATH=

# Smart Routing (Optional - disable for testing)
SMART_ROUTING_ENABLED=false
EOF
```

## Step 4: Install Dependencies and Build

```bash
# Install npm packages
npm install

# Build backend
npm run backend:build

# Build frontend (optional for API testing)
npm run frontend:build
```

## Step 5: Start the Application

```bash
# Make sure uvx is in PATH
export PATH="$HOME/.local/bin:$PATH"

# Start the application
npm start
```

The application should start on `http://localhost:3000`

## Step 6: Test Python MCP Servers

1. **Login to the dashboard:**
   - URL: `http://localhost:3000`
   - Username: `admin`
   - Password: `admin123`

2. **Go to Servers page**

3. **Add a Python MCP server:**
   ```json
   {
     "name": "fetch",
     "command": "uvx",
     "args": ["mcp-server-fetch"],
     "enabled": true
   }
   ```

4. **Check the console output:**
   - You should see: `[fetch] Starting server with command: uvx mcp-server-fetch`
   - You should see: `[fetch] PATH: /Users/.../.local/bin:...`
   - Server should connect successfully

## Debugging

### If you see "spawn uvx ENOENT":

1. **Check uvx is installed:**
   ```bash
   which uvx
   uvx --version
   ```

2. **Check PATH in application:**
   - Look at console output when starting a server
   - Should show: `[server-name] PATH: ...`
   - Verify it includes the directory where uvx is located

3. **Manually test uvx:**
   ```bash
   uvx mcp-server-fetch --help
   ```

### If you see "Connection closed":

1. **Check stderr output:**
   - Look for `[server-name] [stderr]` in console
   - This shows why the Python server is failing

2. **Common issues:**
   - Missing Python packages
   - Network issues downloading packages
   - Python version incompatibility

### Check Logs

The application logs will show:
```
[fetch] Starting server with command: uvx mcp-server-fetch
[fetch] PATH: /Users/ptrinh/.local/bin:/usr/local/bin:...
[fetch] [stderr] <any error messages>
```

## Testing Different MCP Servers

### Test Node.js MCP Server (should work without uvx):

```json
{
  "name": "playwright",
  "command": "npx",
  "args": ["@playwright/mcp@latest", "--headless"],
  "enabled": true
}
```

### Test Python MCP Servers (requires uvx):

```json
{
  "name": "web-fetch",
  "command": "uvx",
  "args": ["web-fetch-mcp"],
  "enabled": true
}
```

```json
{
  "name": "openai-websearch",
  "command": "uvx",
  "args": ["openai-websearch-mcp"],
  "env": {
    "OPENAI_API_KEY": "your-api-key"
  },
  "enabled": true
}
```

## Cleanup

```bash
# Stop the application (Ctrl+C)

# Stop and remove PostgreSQL container
docker stop mcphub-postgres
docker rm mcphub-postgres

# Or if using Homebrew
brew services stop postgresql@16
```

## Committing Fixes

After testing locally and confirming everything works:

```bash
# Make your changes
# Build to verify
npm run backend:build

# Commit
git add .
git commit -m "Your fix description"

# Push to trigger Railway deployment
git push origin main
```

## Railway-Specific Notes

On Railway, uv installs to `$HOME/.cargo/bin` (not `$HOME/.local/bin`).

Our code now checks multiple locations:
- `$HOME/.cargo/bin` (Railway/Linux)
- `$HOME/.local/bin` (macOS/Linux standard)
- `/usr/local/bin` (system-wide)
- `/opt/homebrew/bin` (macOS Homebrew)

This ensures uvx works on both local development and Railway deployment.

## Troubleshooting Railway

If Railway deployment still fails:

1. **Check Railway build logs:**
   - Look for "Installing uv..."
   - Verify uvx installation succeeded

2. **Check Railway runtime logs:**
   - Look for "=== MCPHub Startup Script ==="
   - Verify uvx is found

3. **Check server connection logs:**
   - Look for `[server-name] Starting server with command:`
   - Check the PATH being used
   - Look for stderr output

## Support

If you encounter issues:
1. Check the console output for detailed error messages
2. Verify uvx is installed and in PATH
3. Test uvx manually: `uvx mcp-server-fetch --help`
4. Check the application logs for stderr output
