# 🚀 MCPHub Deployment Guide

## Free Hosting Options

### 1. Railway (Recommended)
- **Free tier**: $5/month credit
- **Database**: PostgreSQL included
- **Custom domain**: Free
- **Deploy**: From GitHub

#### Steps:
1. Push code to GitHub
2. Connect Railway to GitHub
3. Add PostgreSQL database
4. Set environment variables
5. Deploy!

### 2. Render
- **Free tier**: Limited hours
- **Database**: PostgreSQL free tier
- **Custom domain**: Free
- **Sleep**: After 15 minutes inactive

### 3. Fly.io
- **Free tier**: $5/month credit
- **Database**: PostgreSQL
- **Global CDN**: Yes
- **Custom domain**: Free

## Environment Variables

Copy `env.example` to `.env` and configure:

```bash
# Required
DATABASE_URL=postgres://...
JWT_SECRET=your-secret-key

# Optional APIs
AMAP_MAPS_API_KEY=your-amap-key
GOOGLE_API_KEY=your-google-key
BRAVE_API_KEY=your-brave-key
```

## Quick Deploy to Railway

1. **Fork this repository**
2. **Go to [Railway](https://railway.app)**
3. **Connect GitHub account**
4. **New Project → Deploy from GitHub**
5. **Select your forked repository**
6. **Add PostgreSQL database**
7. **Set environment variables**
8. **Deploy!**

## Default Login
- **Username**: admin
- **Password**: admin123
- **Change immediately after first login!**

## Features After Deploy
- ✅ 49+ MCP Tools
- ✅ Web Search capabilities
- ✅ XiaoZhi AI integration
- ✅ Real-time WebSocket connections
- ✅ Smart routing
- ✅ Vector search
