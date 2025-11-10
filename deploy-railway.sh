#!/bin/bash

# Railway Deployment Script
# Project ID: 22dfbeb8-94c5-4b44-ad70-afc2826b0dc7

PROJECT_ID="22dfbeb8-94c5-4b44-ad70-afc2826b0dc7"
RAILWAY_TOKEN="fba4f4ec-bfa0-4d2f-ad93-c153f8e4611b"
XIAOZHI_ENDPOINT="wss://api.xiaozhi.me/mcp/?token=eyJhbGciOiJFUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjQ4NTYzMywiYWdlbnRJZCI6NzQyNjkxLCJlbmRwb2ludElkIjoiYWdlbnRfNzQyNjkxIiwicHVycG9zZSI6Im1jcC1lbmRwb2ludCIsImlhdCI6MTc1OTY2MDc0MCwiZXhwIjoxNzkxMjE4MzQwfQ.c_h41yVA10nm2LUZqujgTz5RupBK8_0QwgcH71eWGaFQEKDABpe1AQPvrqN1T5z4QPCVDvaKJV3ch5-gJk2PZA"

echo "🚀 Deploying MCPHub to Railway..."
echo "Project ID: $PROJECT_ID"
echo ""

# Check if Railway CLI is installed
if ! command -v railway &> /dev/null; then
    echo "❌ Railway CLI is not installed"
    echo "Install it with: npm i -g @railway/cli"
    exit 1
fi

echo "✅ Railway CLI found"
echo ""

# Instructions for manual deployment
echo "📋 Manual Deployment Steps:"
echo ""
echo "1. Login to Railway:"
echo "   railway login"
echo ""
echo "2. Link to your project:"
echo "   railway link --project $PROJECT_ID"
echo ""
echo "3. Set environment variables:"
echo "   railway variables set XIAOZHI_MCP_ENDPOINT=\"$XIAOZHI_ENDPOINT\""
echo "   railway variables set NODE_ENV=production"
echo "   railway variables set JWT_SECRET=\$(openssl rand -base64 32)"
echo ""
echo "4. Deploy:"
echo "   railway up"
echo ""
echo "5. Check deployment status:"
echo "   railway status"
echo ""
echo "6. View logs:"
echo "   railway logs"
echo ""
echo "🔗 XiaoZhi MCP Endpoint configured:"
echo "   $XIAOZHI_ENDPOINT"
