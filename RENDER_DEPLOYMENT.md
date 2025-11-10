# 🚀 MCPHub Deployment to Render.com

## Quick Setup

1. **Go to [Render.com](https://render.com)**
2. **Sign up/Login** with your GitHub account
3. **Click "New +"** → **"Web Service"**
4. **Connect Repository**: Select `tvhphuong/xiaozhi-mcphub`
5. **Configure Service**:
   - **Name**: `xiaozhi-mcphub`
   - **Environment**: `Node`
   - **Build Command**: `npm install && npm run build`
   - **Start Command**: `npm start`
   - **Node Version**: `20`

## Environment Variables

Add these in Render dashboard:

```
NODE_ENV=production
JWT_SECRET=your-jwt-secret-here
DATABASE_URL=your-postgres-url-here
```

## Auto-Deploy

- ✅ **Automatic deployments** from GitHub
- ✅ **Zero downtime** deployments
- ✅ **Free tier** available
- ✅ **Better reliability** than Railway

## Manual Deploy

```bash
# Push to GitHub triggers auto-deploy
git push origin main
```

## Health Check

- **URL**: `https://xiaozhi-mcphub.onrender.com`
- **Health Endpoint**: `https://xiaozhi-mcphub.onrender.com/health`

## Troubleshooting

If deployment fails:
1. Check **Build Logs** in Render dashboard
2. Verify **Environment Variables** are set
3. Ensure **Node Version** is 20+
4. Check **Build Command** is correct

## Advantages over Railway

- ✅ **More reliable** platform
- ✅ **Better free tier**
- ✅ **Simpler deployment** process
- ✅ **No timeout issues**
- ✅ **Better service management**
