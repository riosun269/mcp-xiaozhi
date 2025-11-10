#!/bin/bash

# MCPHub Render.com Deployment Script

echo "🚀 MCPHub Render.com Deployment"
echo "================================"

# Check if we're in the right directory
if [ ! -f "package.json" ]; then
    echo "❌ Error: package.json not found. Please run this script from the project root."
    exit 1
fi

# Check if git is clean
if [ -n "$(git status --porcelain)" ]; then
    echo "⚠️  Warning: You have uncommitted changes."
    echo "Do you want to commit them? (y/n)"
    read -r response
    if [ "$response" = "y" ]; then
        git add .
        git commit -m "Deploy to Render.com - $(date)"
    fi
fi

# Push to GitHub
echo "📤 Pushing to GitHub..."
git push origin main

if [ $? -eq 0 ]; then
    echo "✅ Successfully pushed to GitHub!"
    echo ""
    echo "🎯 Next steps:"
    echo "1. Go to https://render.com"
    echo "2. Sign up/Login with GitHub"
    echo "3. Click 'New +' → 'Web Service'"
    echo "4. Connect repository: tvhphuong/xiaozhi-mcphub"
    echo "5. Configure service:"
    echo "   - Name: xiaozhi-mcphub"
    echo "   - Environment: Node"
    echo "   - Build Command: npm install && npm run build"
    echo "   - Start Command: npm start"
    echo "   - Node Version: 20"
    echo "6. Add environment variables:"
    echo "   - NODE_ENV=production"
    echo "   - JWT_SECRET=your-jwt-secret-here"
    echo "   - DATABASE_URL=your-postgres-url-here"
    echo "7. Click 'Create Web Service'"
    echo ""
    echo "🎉 Your MCPHub will be deployed automatically!"
else
    echo "❌ Failed to push to GitHub. Please check your git configuration."
    exit 1
fi
