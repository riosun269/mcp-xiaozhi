# 🚂 Railway Deployment Guide for MCPHub

## Quick Deploy to Your Railway Project

### Project Information
- **Project ID**: `22dfbeb8-94c5-4b44-ad70-afc2826b0dc7`
- **XiaoZhi MCP Endpoint**: Pre-configured

---

## Option 1: Deploy via Railway CLI (Recommended)

### Step 1: Login to Railway

```bash
railway login
```

This will open your browser for authentication.

### Step 2: Link to Your Project

```bash
cd /Volumes/Data/MCP/mcphub/xiaozhi-mcphub
railway link --project 22dfbeb8-94c5-4b44-ad70-afc2826b0dc7
```

### Step 3: Set Environment Variables

```bash
# Required variables
railway variables set NODE_ENV=production
railway variables set JWT_SECRET=$(openssl rand -base64 32)

# XiaoZhi MCP Endpoint
railway variables set XIAOZHI_MCP_ENDPOINT="wss://api.xiaozhi.me/mcp/?token=eyJhbGciOiJFUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjQ4NTYzMywiYWdlbnRJZCI6NzQyNjkxLCJlbmRwb2ludElkIjoiYWdlbnRfNzQyNjkxIiwicHVycG9zZSI6Im1jcC1lbmRwb2ludCIsImlhdCI6MTc1OTY2MDc0MCwiZXhwIjoxNzkxMjE4MzQwfQ.c_h41yVA10nm2LUZqujgTz5RupBK8_0QwgcH71eWGaFQEKDABpe1AQPvrqN1T5z4QPCVDvaKJV3ch5-gJk2PZA"

# Optional: Database (if using PostgreSQL)
# railway variables set DATABASE_URL="postgres://..."

# Optional: API Keys
# railway variables set AMAP_MAPS_API_KEY="your-key"
# railway variables set GOOGLE_API_KEY="your-key"
# railway variables set BRAVE_API_KEY="your-key"
```

### Step 4: Deploy

```bash
railway up
```

This will:
- Build your application
- Deploy to Railway
- Start the server

### Step 5: Monitor Deployment

```bash
# Check deployment status
railway status

# View logs
railway logs

# Get the deployment URL
railway domain
```

---

## Option 2: Deploy via Railway Dashboard

### Step 1: Go to Railway Dashboard

Visit: https://railway.app/project/22dfbeb8-94c5-4b44-ad70-afc2826b0dc7

### Step 2: Connect GitHub Repository

1. Click **"New Service"** or **"Deploy"**
2. Select **"Deploy from GitHub repo"**
3. Choose your repository: `tvhphuong/xiaozhi-mcphub`
4. Select branch: `main`

### Step 3: Configure Build Settings

Railway will automatically detect the `railway.json` configuration:
- **Build Command**: Auto-detected
- **Start Command**: `node src/minimal-server.js`

### Step 4: Set Environment Variables

In the Railway dashboard, go to **Variables** and add:

```
NODE_ENV=production
JWT_SECRET=<generate-a-secure-secret>
XIAOZHI_MCP_ENDPOINT=wss://api.xiaozhi.me/mcp/?token=eyJhbGciOiJFUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjQ4NTYzMywiYWdlbnRJZCI6NzQyNjkxLCJlbmRwb2ludElkIjoiYWdlbnRfNzQyNjkxIiwicHVycG9zZSI6Im1jcC1lbmRwb2ludCIsImlhdCI6MTc1OTY2MDc0MCwiZXhwIjoxNzkxMjE4MzQwfQ.c_h41yVA10nm2LUZqujgTz5RupBK8_0QwgcH71eWGaFQEKDABpe1AQPvrqN1T5z4QPCVDvaKJV3ch5-gJk2PZA
```

### Step 5: Deploy

Click **"Deploy"** and Railway will:
1. Clone your repository
2. Build the application
3. Start the server
4. Provide a public URL

---

## Option 3: Trigger Redeploy (If Already Deployed)

If your service is already deployed and you just want to redeploy:

### Via CLI:
```bash
railway up --detach
```

### Via Dashboard:
1. Go to your project: https://railway.app/project/22dfbeb8-94c5-4b44-ad70-afc2826b0dc7
2. Click on your service
3. Click **"Redeploy"** or **"Deploy Latest"**

### Via GitHub Push:
```bash
git push origin main
```
Railway will automatically detect the push and redeploy.

---

## Verify Deployment

Once deployed, test your endpoints:

```bash
# Get your Railway URL
RAILWAY_URL=$(railway domain)

# Test health check
curl $RAILWAY_URL/health

# Test root endpoint
curl $RAILWAY_URL/

# Test with XiaoZhi endpoint
curl $RAILWAY_URL/test
```

Expected response from `/health`:
```json
{
  "status": "healthy",
  "message": "Minimal server is running",
  "timestamp": "2025-10-05T...",
  "environment": "production"
}
```

---

## Troubleshooting

### Build Fails
- Check logs: `railway logs`
- Verify `package.json` has correct dependencies
- Ensure `railway.json` is present

### Service Won't Start
- Check environment variables are set
- Verify start command: `node src/minimal-server.js`
- Check logs for errors

### Can't Connect to XiaoZhi
- Verify `XIAOZHI_MCP_ENDPOINT` is set correctly
- Check token hasn't expired
- Test WebSocket connection

---

## Configuration Files

This deployment uses:
- **`railway.json`**: Railway configuration
- **`src/minimal-server.js`**: Lightweight server for Railway
- **`package.json`**: Dependencies and start script

---

## Support

- **Railway Docs**: https://docs.railway.app
- **Railway Dashboard**: https://railway.app/dashboard
- **Project URL**: https://railway.app/project/22dfbeb8-94c5-4b44-ad70-afc2826b0dc7

---

## Next Steps

After deployment:
1. ✅ Test all endpoints
2. ✅ Configure custom domain (optional)
3. ✅ Set up monitoring
4. ✅ Add PostgreSQL database (if needed)
5. ✅ Configure additional API keys

🎉 Your MCPHub is now deployed on Railway!
