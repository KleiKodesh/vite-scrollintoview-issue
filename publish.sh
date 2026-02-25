#!/bin/bash

# Script to publish the reproduction to GitHub
# Usage: ./publish.sh YOUR_GITHUB_USERNAME

if [ -z "$1" ]; then
    echo "Error: Please provide your GitHub username"
    echo "Usage: ./publish.sh YOUR_GITHUB_USERNAME"
    exit 1
fi

USERNAME=$1
REPO_NAME="vite-scrollintoview-issue"

echo "📦 Publishing Vite scrollIntoView issue reproduction..."
echo "GitHub Username: $USERNAME"
echo "Repository: $REPO_NAME"
echo ""

# Initialize git if not already initialized
if [ ! -d .git ]; then
    echo "🔧 Initializing git repository..."
    git init
    git add .
    git commit -m "Initial commit: Vite scrollIntoView issue reproduction"
    git branch -M main
fi

# Add remote
echo "🔗 Adding GitHub remote..."
git remote add origin "https://github.com/$USERNAME/$REPO_NAME.git" 2>/dev/null || \
git remote set-url origin "https://github.com/$USERNAME/$REPO_NAME.git"

echo ""
echo "✅ Setup complete!"
echo ""
echo "📋 Next steps:"
echo "1. Create the repository on GitHub:"
echo "   https://github.com/new"
echo "   - Name: $REPO_NAME"
echo "   - Description: Minimal reproduction of scrollIntoView positioning issue in Vite dev mode"
echo "   - Make it public"
echo "   - Don't initialize with README"
echo ""
echo "2. Push the code:"
echo "   git push -u origin main"
echo ""
echo "3. Submit the issue:"
echo "   https://github.com/vitejs/vite/issues/new"
echo "   Copy from: ../VITE_ISSUE_REPORT.md"
echo "   Repository link: https://github.com/$USERNAME/$REPO_NAME"
echo ""
