# Cryptal Wallet - Deployment Guide

## Vercel Deployment Fix

The 404 error you're encountering is because Vercel is trying to deploy a React Native/Expo app which requires special configuration.

## Solution Steps:

### Option 1: Deploy as Static Web App (Recommended for Testing)

1. **Install Dependencies Locally:**
```bash
npm install --legacy-peer-deps
```

2. **Build the Web Version Locally:**
```bash
npx expo export:web
```

3. **Deploy the Built Folder:**
- The build will create a `web-build` folder
- Deploy this folder directly to Vercel using the Vercel CLI:
```bash
npx vercel --prod web-build
```

### Option 2: Use a Different Hosting Service

Since this is primarily a mobile wallet app, consider these alternatives:

1. **For Mobile App Distribution:**
   - Use Expo EAS Build for iOS/Android
   - Deploy to App Store and Google Play

2. **For Web Demo:**
   - Use Netlify (better Expo support)
   - Use GitHub Pages with manual build
   - Use Firebase Hosting

### Option 3: Create a Landing Page

Since crypto wallets are primarily mobile apps, create a simple landing page instead:

1. Create a new Next.js project for the landing page
2. Link to mobile app downloads
3. Show features and screenshots

## Quick Fix for Vercel:

The configuration I've added should work, but if you still get errors:

1. **Check Node Version:**
   - Vercel uses Node 18 by default
   - Add this to package.json if needed:
   ```json
   "engines": {
     "node": ">=16.0.0"
   }
   ```

2. **Build Command Issues:**
   - If `expo export:web` fails, try:
   ```bash
   npx expo build:web
   ```

3. **Environment Variables:**
   - Ensure no sensitive data is exposed
   - Add any required env vars in Vercel dashboard

## Recommended Approach:

Given that Cryptal is a crypto wallet, the best approach is:

1. **Mobile First:** Focus on mobile app development using Expo
2. **Landing Page:** Create a separate Next.js landing page for marketing
3. **Web App:** If web version is needed, deploy separately with proper security

## Security Considerations:

⚠️ **Important:** Crypto wallets should NOT expose private keys or mnemonics in web builds. The current web deployment is for demonstration only and should not be used for real funds.

## Alternative Build Setup:

If you want to continue with Vercel, create a simplified build:

```json
// vercel.json
{
  "functions": {
    "api/index.js": {
      "maxDuration": 30
    }
  },
  "rewrites": [
    { "source": "/(.*)", "destination": "/" }
  ]
}
```

## Support:

For specific Vercel errors:
- Check build logs in Vercel dashboard
- Ensure all dependencies are compatible with web
- Remove native-only dependencies from web build
