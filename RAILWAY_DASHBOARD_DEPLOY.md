# 🎯 Deploy to Railway via Dashboard (Easiest Method)

## Your Project Information
- **Project ID**: `22dfbeb8-94c5-4b44-ad70-afc2826b0dc7`
- **Project URL**: https://railway.app/project/22dfbeb8-94c5-4b44-ad70-afc2826b0dc7
- **GitHub Repo**: `tvhphuong/xiaozhi-mcphub`

---

## 🚀 Quick Deploy (5 Minutes)

### Step 1: Open Your Railway Project
The project dashboard should already be open in your browser. If not:
```
https://railway.app/project/22dfbeb8-94c5-4b44-ad70-afc2826b0dc7
```

### Step 2: Create a New Service

1. Click the **"+ New"** button or **"New Service"** button
2. Select **"GitHub Repo"**
3. If prompted, authorize Railway to access your GitHub account
4. Search for and select: **`tvhphuong/xiaozhi-mcphub`**
5. Click **"Add Service"** or **"Deploy"**

### Step 3: Configure the Service

Once the service is created:

1. Click on the newly created service
2. Go to the **"Settings"** tab
3. Under **"Build"**, verify:
   - **Build Command**: (leave empty, will auto-detect)
   - **Start Command**: `node src/minimal-server.js`
4. Under **"Deploy"**, set:
   - **Watch Paths**: (leave default or set to `/`)
   - **Branch**: `main`

### Step 4: Set Environment Variables

1. Click on the **"Variables"** tab
2. Click **"+ New Variable"** and add each of these:

```
NODE_ENV=production
```

```
JWT_SECRET=your-generated-secret-here
```
(Generate a secure secret with: `openssl rand -base64 32`)

```
XIAOZHI_MCP_ENDPOINT=wss://api.xiaozhi.me/mcp/?token=eyJhbGciOiJFUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjQ4NTYzMywiYWdlbnRJZCI6NzQyNjkxLCJlbmRwb2ludElkIjoiYWdlbnRfNzQyNjkxIiwicHVycG9zZSI6Im1jcC1lbmRwb2ludCIsImlhdCI6MTc1OTY2MDc0MCwiZXhwIjoxNzkxMjE4MzQwfQ.c_h41yVA10nm2LUZqujgTz5RupBK8_0QwgcH71eWGaFQEKDABpe1AQPvrqN1T5z4QPCVDvaKJV3ch5-gJk2PZA
```

3. Click **"Add"** for each variable

### Step 5: Deploy

1. Railway will automatically start deploying after you add the service
2. Watch the **"Deployments"** tab for progress
3. The build should complete in 2-5 minutes

### Step 6: Get Your Service URL

1. Go to the **"Settings"** tab
2. Scroll to **"Networking"** or **"Domains"**
3. Click **"Generate Domain"** to get a public URL
4. Your service will be available at: `https://your-service.railway.app`

---

## ✅ Verify Deployment

Once deployed, test your endpoints:

### Health Check
```bash
curl https://your-service.railway.app/health
```

Expected response:
```json
{
  "status": "healthy",
  "message": "Minimal server is running",
  "timestamp": "2025-10-05T...",
  "environment": "production"
}
```

### Test Endpoint
```bash
curl https://your-service.railway.app/test
```

### Root Endpoint
```bash
curl https://your-service.railway.app/
```

---

## 🔧 Troubleshooting

### "No service found" or "Service doesn't exist"

If you see this error:
1. Make sure you created a **New Service** (not just opened the project)
2. The service should appear as a card/box in your project dashboard
3. If no service exists, click **"+ New"** → **"GitHub Repo"** → Select your repo

### Build Fails

Check the build logs in the **"Deployments"** tab. Common issues:
- Missing dependencies: Make sure `package.json` is committed
- Build command: Railway should auto-detect, but you can set it to `npm run build`
- Node version: Railway uses Node 18+ by default

### Service Won't Start

1. Check the **"Logs"** tab for errors
2. Verify the start command is: `node src/minimal-server.js`
3. Make sure all required environment variables are set
4. Check that port binding uses `process.env.PORT`

### Can't Access the Service

1. Make sure you generated a domain in **Settings** → **"Networking"**
2. Wait 1-2 minutes after deployment for DNS to propagate
3. Check deployment status is "Active" or "Success"

---

## 📊 Monitor Your Service

### View Logs
1. Click on your service
2. Go to **"Logs"** tab
3. See real-time logs of your application

### View Metrics
1. Go to **"Metrics"** tab
2. See CPU, Memory, and Network usage

### Redeploy
1. Go to **"Deployments"** tab
2. Click **"Redeploy"** on any deployment
3. Or push to GitHub main branch for auto-deploy

---

## 🎉 Success!

Your MCPHub is now deployed on Railway with:
- ✅ XiaoZhi MCP endpoint configured
- ✅ Auto-deploy on git push
- ✅ Environment variables set
- ✅ Public URL generated

### Next Steps:
1. Test all endpoints
2. Configure custom domain (optional)
3. Add PostgreSQL database (if needed)
4. Monitor logs and metrics

---

## 🆘 Still Having Issues?

If you're still seeing "no service" or deployment issues:

### Option A: Manual Service Creation
1. In Railway dashboard, click **"+ New"**
2. Select **"Empty Service"**
3. Then go to **"Settings"** → **"Source"** → Connect to GitHub
4. Select your repository

### Option B: Use Railway Template
1. Create a `railway.toml` file (see below)
2. Push to GitHub
3. Railway will auto-configure

### Option C: Contact Support
- Railway Discord: https://discord.gg/railway
- Railway Docs: https://docs.railway.app

---

## 📝 railway.toml (Alternative Configuration)

If you want to use a configuration file instead:

```toml
[build]
builder = "NIXPACKS"

[deploy]
startCommand = "node src/minimal-server.js"
restartPolicyType = "ON_FAILURE"
restartPolicyMaxRetries = 10
```

Save this as `railway.toml` in your project root and push to GitHub.

---

**Need help?** The Railway dashboard is the easiest way to deploy. Just follow the steps above and you'll be live in minutes! 🚀
