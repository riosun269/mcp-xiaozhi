#!/bin/bash

# Interactive Railway Deployment Script
# This script will guide you through deploying to Railway

set -e

PROJECT_ID="22dfbeb8-94c5-4b44-ad70-afc2826b0dc7"
XIAOZHI_ENDPOINT="wss://api.xiaozhi.me/mcp/?token=eyJhbGciOiJFUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjQ4NTYzMywiYWdlbnRJZCI6NzQyNjkxLCJlbmRwb2ludElkIjoiYWdlbnRfNzQyNjkxIiwicHVycG9zZSI6Im1jcC1lbmRwb2ludCIsImlhdCI6MTc1OTY2MDc0MCwiZXhwIjoxNzkxMjE4MzQwfQ.c_h41yVA10nm2LUZqujgTz5RupBK8_0QwgcH71eWGaFQEKDABpe1AQPvrqN1T5z4QPCVDvaKJV3ch5-gJk2PZA"

echo "🚂 Railway Deployment Script"
echo "============================"
echo ""
echo "Project ID: $PROJECT_ID"
echo ""

# Check if Railway CLI is installed
if ! command -v railway &> /dev/null; then
    echo "❌ Railway CLI is not installed"
    echo ""
    echo "Install it with:"
    echo "  npm i -g @railway/cli"
    echo ""
    echo "Or with Homebrew:"
    echo "  brew install railway"
    exit 1
fi

echo "✅ Railway CLI found"
echo ""

# Step 1: Login
echo "📝 Step 1: Login to Railway"
echo "This will open your browser for authentication..."
echo ""
read -p "Press Enter to continue..."
railway login

if [ $? -ne 0 ]; then
    echo "❌ Login failed. Please try again."
    exit 1
fi

echo ""
echo "✅ Login successful!"
echo ""

# Step 2: Link project
echo "📝 Step 2: Linking to project..."
railway link --project $PROJECT_ID

if [ $? -ne 0 ]; then
    echo "❌ Failed to link project. Please check your project ID."
    exit 1
fi

echo ""
echo "✅ Project linked!"
echo ""

# Step 3: Check current environment
echo "📝 Step 3: Checking project status..."
railway status || true
echo ""

# Step 4: Set environment variables
echo "📝 Step 4: Setting environment variables..."
echo ""

# Generate JWT secret
JWT_SECRET=$(openssl rand -base64 32)

echo "Setting NODE_ENV..."
railway variables set NODE_ENV=production

echo "Setting JWT_SECRET..."
railway variables set JWT_SECRET="$JWT_SECRET"

echo "Setting XIAOZHI_MCP_ENDPOINT..."
railway variables set XIAOZHI_MCP_ENDPOINT="$XIAOZHI_ENDPOINT"

echo ""
echo "✅ Environment variables set!"
echo ""

# Step 5: Deploy
echo "📝 Step 5: Deploying to Railway..."
echo ""
read -p "Ready to deploy? Press Enter to continue..."

railway up

if [ $? -ne 0 ]; then
    echo "❌ Deployment failed. Check the logs above."
    exit 1
fi

echo ""
echo "✅ Deployment initiated!"
echo ""

# Step 6: Get deployment info
echo "📝 Step 6: Getting deployment information..."
echo ""

echo "Deployment status:"
railway status

echo ""
echo "Recent logs:"
railway logs --limit 50

echo ""
echo "🎉 Deployment Complete!"
echo ""
echo "Next steps:"
echo "  - View logs: railway logs"
echo "  - Check status: railway status"
echo "  - Get URL: railway domain"
echo ""
echo "Your XiaoZhi MCP endpoint is configured at:"
echo "  $XIAOZHI_ENDPOINT"
echo ""
