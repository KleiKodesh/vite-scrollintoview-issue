# Publishing This Reproduction to GitHub

## Steps to Publish

1. **Create a new GitHub repository**
   - Go to https://github.com/new
   - Name it: `vite-scrollintoview-issue`
   - Description: "Minimal reproduction of scrollIntoView positioning issue in Vite dev mode"
   - Make it public
   - Don't initialize with README (we already have one)

2. **Initialize git and push**

   ```bash
   cd scroll-issue-repro
   git init
   git add .
   git commit -m "Initial commit: Vite scrollIntoView issue reproduction"
   git branch -M main
   git remote add origin https://github.com/[YOUR_USERNAME]/vite-scrollintoview-issue.git
   git push -u origin main
   ```

3. **Update the issue report**
   - Open `../VITE_ISSUE_REPORT.md`
   - Replace `[YOUR_USERNAME]` with your actual GitHub username
   - The link should be: `https://github.com/[YOUR_USERNAME]/vite-scrollintoview-issue`

4. **Submit the issue**
   - Go to https://github.com/vitejs/vite/issues/new
   - Copy the contents of `../VITE_ISSUE_REPORT.md`
   - Paste into the issue form
   - Submit

## What's Included

This reproduction includes:

- ✅ Minimal Vue 3 + Vite setup
- ✅ TypeScript support with type checking
- ✅ Clear visual demonstration of the issue
- ✅ Console logging to show position discrepancy
- ✅ Instructions to test both dev and production modes
- ✅ Clean, focused code without unnecessary dependencies

## Testing Before Publishing

Make sure to test both modes:

```bash
# Test dev mode (issue present)
npm run dev

# Test production mode (issue absent)
npm run build
npm run preview

# Verify type checking passes
npm run type-check
```

All three commands should work without errors.
