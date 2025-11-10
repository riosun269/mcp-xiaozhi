# Railway Deployment Checklist - UVX Fix

## Pre-Deployment Checklist

- [x] `nixpacks.toml` created with uv installation
- [x] `Dockerfile` updated with uv support
- [x] Documentation created (`RAILWAY_UVX_FIX.md`)
- [x] README files updated (English and Chinese)
- [x] Changes summary documented

## Deployment Steps

### 1. Review Changes
```bash
# Check what files were modified
git status

# Review the changes
git diff nixpacks.toml
git diff Dockerfile
git diff README.md
git diff README.zh.md
```

### 2. Commit Changes
```bash
# Stage all changes
git add nixpacks.toml Dockerfile RAILWAY_UVX_FIX.md README.md README.zh.md CHANGES_UVX_FIX.md DEPLOY_CHECKLIST.md

# Commit with descriptive message
git commit -m "Add uvx support for Python MCP servers on Railway

- Add nixpacks.toml for Railway build configuration
- Update Dockerfile to install uv/uvx
- Add comprehensive documentation
- Update README files with troubleshooting section

Fixes: Error: spawn uvx ENOENT when installing Python MCP servers"

# Push to repository
git push origin main
```

### 3. Monitor Railway Deployment

1. **Go to Railway Dashboard**
   - Navigate to your project
   - Watch the deployment logs

2. **Look for Key Indicators:**
   - ✅ "Using nixpacks.toml configuration"
   - ✅ "Installing uv..."
   - ✅ "uv installed successfully"
   - ✅ Build completes without errors
   - ✅ Application starts successfully

3. **Check Build Logs for:**
   ```
   [setup] Installing nodejs_22, python312, curl
   [install] Downloading uv installer...
   [install] Installing uv...
   [build] Building backend...
   [build] Building frontend...
   [deploy] Starting application...
   ```

### 4. Verify Deployment

1. **Access your MCPHub instance:**
   ```
   https://your-app.railway.app
   ```

2. **Login with admin credentials:**
   - Username: `admin`
   - Password: `admin123` (or your custom password)

3. **Test Python MCP Server Installation:**
   - Go to "Market" or "Servers" page
   - Try installing `fetch` server:
     - Name: `fetch`
     - Command: `uvx`
     - Args: `["mcp-server-fetch"]`
   - Click "Install" or "Add Server"
   - Check server status - should show "Connected" ✅

4. **Verify No Errors:**
   - Check the logs page
   - Should NOT see "spawn uvx ENOENT" error
   - Server should connect successfully

### 5. Test Additional Python Servers (Optional)

Try installing these to further verify:

**web-fetch:**
```json
{
  "name": "web-fetch",
  "command": "uvx",
  "args": ["web-fetch-mcp"]
}
```

**openai-websearch-mcp:**
```json
{
  "name": "openai-websearch",
  "command": "uvx",
  "args": ["openai-websearch-mcp"],
  "env": {
    "OPENAI_API_KEY": "your-api-key"
  }
}
```

## Troubleshooting

### If Build Fails

1. **Check Railway Logs:**
   - Look for error messages during setup/install phase
   - Verify curl is available
   - Check network connectivity

2. **Common Issues:**
   - **Timeout:** First build may take 5-10 minutes (uv installation)
   - **Network Error:** Retry the deployment
   - **Permission Error:** Check Railway service permissions

### If uvx Still Not Found

1. **Verify nixpacks.toml is being used:**
   ```bash
   # Check Railway logs for:
   "Using nixpacks.toml configuration"
   ```

2. **Check PATH in runtime:**
   - Add debug logging to see PATH
   - Verify `$HOME/.cargo/bin` is included

3. **Manual verification (if Railway shell access available):**
   ```bash
   which uvx
   uvx --version
   echo $PATH
   ```

### If Application Won't Start

1. **Check start command:**
   - Should be: `export PATH="$HOME/.cargo/bin:$PATH" && node dist/index.js`

2. **Verify build artifacts:**
   - `dist/` directory should exist
   - `dist/index.js` should be present

3. **Check environment variables:**
   - `DATABASE_URL` is set
   - All required env vars are configured

## Post-Deployment

### Update Documentation

- [ ] Update deployment status in `DEPLOYMENT_STATUS.md` (if exists)
- [ ] Note the deployment date and version
- [ ] Document any custom configurations

### Notify Users

If this is a production deployment:
- [ ] Notify users about the fix
- [ ] Update any external documentation
- [ ] Announce Python MCP server support

### Monitor

- [ ] Monitor error logs for 24 hours
- [ ] Check server connection stability
- [ ] Verify Python MCP servers stay connected
- [ ] Monitor resource usage (CPU/Memory)

## Rollback Plan

If issues occur:

1. **Revert the changes:**
   ```bash
   git revert HEAD
   git push origin main
   ```

2. **Or rollback in Railway:**
   - Go to Deployments tab
   - Select previous successful deployment
   - Click "Redeploy"

3. **Disable Python servers temporarily:**
   - In MCPHub UI, disable all Python-based servers
   - Keep Node.js servers running

## Success Criteria

✅ Deployment is successful when:
- [ ] Build completes without errors
- [ ] Application starts and is accessible
- [ ] Can login to admin dashboard
- [ ] Can install Python MCP servers without errors
- [ ] Python servers show "Connected" status
- [ ] No "spawn uvx ENOENT" errors in logs
- [ ] Existing Node.js servers still work

## Notes

- First deployment with uv may take longer (5-10 minutes)
- Subsequent deployments will be faster (cached)
- uv installation adds ~50MB to the image size
- Python 3.12 is included in the build

## Support

If you need help:
1. Check [RAILWAY_UVX_FIX.md](RAILWAY_UVX_FIX.md)
2. Review Railway build logs
3. Check application logs in MCPHub
4. Open GitHub issue with logs and error details

---

**Deployment Date:** _________________

**Deployed By:** _________________

**Railway Project:** _________________

**Status:** ⬜ Success ⬜ Failed ⬜ Rolled Back
