# 🎨 Accessing MCPHub UI

## 🌐 Your Deployment URL

**Production URL**: https://xiaozhi-mcphub-production.up.railway.app

---

## 📱 How to Access the UI

### Option 1: After Full Deployment (Recommended)

I've just updated the Railway configuration to deploy the **full MCPHub application with UI**. 

**Steps:**
1. Wait 3-5 minutes for Railway to rebuild and redeploy
2. Visit: **https://xiaozhi-mcphub-production.up.railway.app**
3. You should see the MCPHub dashboard/UI

**Check deployment status:**
- Go to Railway dashboard → xiaozhi-mcphub service → "Deployments" tab
- Wait for the new deployment to show "Active" status

### Option 2: Manual Redeploy in Railway Dashboard

If the automatic deployment doesn't trigger:

1. Go to Railway dashboard
2. Click on **xiaozhi-mcphub** service
3. Go to **"Settings"** tab
4. Under **"Deploy"** section, find **"Start Command"**
5. Change it to: `npm run build && node dist/index.js`
6. Click **"Redeploy"** in the Deployments tab

---

## 🔐 Default Login Credentials

Once the UI is accessible:

- **Username**: `admin`
- **Password**: `admin123`

⚠️ **Important**: Change these credentials immediately after first login!

---

## 📊 Available UI Pages

After logging in, you'll have access to:

1. **Dashboard** - Overview of your MCP servers and tools
2. **Servers** - Manage MCP server connections
3. **Tools** - Browse and manage available MCP tools
4. **Groups** - Organize tools into groups
5. **Market** - Discover new MCP servers
6. **Logs** - View system logs
7. **Settings** - Configure your MCPHub instance

---

## 🧪 Verify Deployment

### Check if UI is Ready:

```bash
# Check if the homepage returns HTML (not JSON)
curl -s https://xiaozhi-mcphub-production.up.railway.app/ | head -20
```

**If you see HTML with `<html>`, `<head>`, etc.** → ✅ UI is ready!  
**If you see JSON** → ⏳ Still using minimal server, wait for redeploy

### Check API Endpoints:

```bash
# Health check
curl https://xiaozhi-mcphub-production.up.railway.app/api/health

# API status
curl https://xiaozhi-mcphub-production.up.railway.app/api/status
```

---

## 🔧 Troubleshooting

### "Cannot GET /" or 404 Error

**Cause**: Frontend files not built or served correctly

**Solution**:
1. Check Railway logs for build errors
2. Verify start command is: `npm run build && node dist/index.js`
3. Make sure `frontend/dist` directory exists after build

### Still Seeing JSON Response

**Cause**: Still running minimal server

**Solution**:
1. Check Railway "Deployments" tab - new deployment should be in progress
2. If not, manually trigger redeploy
3. Verify the start command was updated

### Build Fails

**Cause**: Missing dependencies or build errors

**Solution**:
1. Check Railway logs in "Deployments" tab
2. Common issues:
   - Missing `NODE_ENV` variable
   - TypeScript compilation errors
   - Frontend build errors

**Fix**: Make sure these environment variables are set:
```
NODE_ENV=production
JWT_SECRET=<your-secret>
```

### Can't Login

**Cause**: Database not initialized or JWT secret missing

**Solution**:
1. Make sure `JWT_SECRET` environment variable is set
2. Check if PostgreSQL database is connected (optional)
3. Check logs for database initialization errors

---

## 📈 Current Deployment Status

**Current Status**: Minimal server (API only)  
**Target Status**: Full server with UI  
**Action Required**: Wait for automatic redeploy (3-5 minutes)

---

## 🎯 Next Steps

1. ⏳ **Wait for redeploy** (Railway should auto-deploy after git push)
2. 🌐 **Visit the URL** once deployment completes
3. 🔐 **Login** with default credentials
4. 🔒 **Change password** immediately
5. ⚙️ **Configure** your MCP servers and tools

---

## 📞 Need Help?

If the UI doesn't appear after 10 minutes:

1. Check Railway dashboard → Deployments tab → View logs
2. Look for any build or runtime errors
3. Verify the start command in Settings
4. Try manual redeploy

---

## 🚀 Quick Access

Once deployed, bookmark these URLs:

- **UI Dashboard**: https://xiaozhi-mcphub-production.up.railway.app
- **API Health**: https://xiaozhi-mcphub-production.up.railway.app/api/health
- **API Docs**: https://xiaozhi-mcphub-production.up.railway.app/api-docs (if enabled)

---

**The redeploy is in progress! Check back in 3-5 minutes to access your MCPHub UI!** 🎉
