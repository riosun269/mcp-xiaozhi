# 🔄 How to Redeploy on Railway

## Option 1: From Deployments Tab (Most Common)

1. **Go to**: https://railway.app/project/22dfbeb8-94c5-4b44-ad70-afc2826b0dc7
2. **Click**: "xiaozhi-mcphub" service
3. **Click**: "Deployments" tab (at the top)
4. **Find the latest deployment** (should be at the top, marked "ACTIVE")
5. **Click the three dots (⋮)** on the right side of the deployment
6. **Select**: "Redeploy" or "Restart"

## Option 2: From Deployment Details

1. **Go to**: "Deployments" tab
2. **Click on the latest deployment** (the one marked ACTIVE)
3. **Look for a button** that says:
   - "Redeploy"
   - "Restart"
   - "Rollback and Redeploy"
4. **Click it**

## Option 3: Trigger New Deployment from GitHub

1. **Go to**: "Settings" tab
2. **Find**: "Source" or "GitHub" section
3. **Look for**: "Deploy Now" or "Trigger Deploy" button
4. **Click it**

## Option 4: Deploy Specific Commit

1. **Go to**: "Deployments" tab
2. **Scroll down to HISTORY** section
3. **Find this commit**: "Fix: Change start script to use full backend (dist/index.js)"
4. **Click the three dots (⋮)** next to it
5. **Select**: "Deploy" or "Deploy this commit"

## Option 5: Delete and Recreate Service (Last Resort)

If nothing else works:
1. **Settings** tab → Scroll to bottom
2. **Click**: "Remove Service" (this won't delete your data)
3. **Then**: Add service again from GitHub
4. **Select**: tvhphuong/xiaozhi-mcphub repository
5. **Configure**: Environment variables again

---

## 🎯 What You're Looking For:

Any button or menu option that says:
- "Redeploy"
- "Restart"
- "Deploy"
- "Trigger Deploy"
- "Deploy Now"

---

## 📸 Where to Look:

- **Top right** of deployment details
- **Three dots menu (⋮)** next to deployments
- **Settings tab** → Source section
- **Deployments tab** → Click on a deployment

---

## ⚡ Alternative: Force Deploy via Code Change

If you can't find any redeploy button, I can make a small code change that will force Railway to deploy automatically.

Let me know which option you can find!
