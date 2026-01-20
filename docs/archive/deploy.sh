#!/bin/bash

# Terminal Portfolio Deployment Script
# Usage: ./deploy.sh

set -e

echo "🚀 Terminal Portfolio Deployment Helper"
echo "========================================"
echo ""

# Check if git is initialized
if [ ! -d .git ]; then
    echo "📦 Initializing Git repository..."
    git init
    git branch -M main
    echo "✅ Git initialized"
else
    echo "✅ Git repository already initialized"
fi

# Check if remote exists
if ! git remote | grep -q origin; then
    echo ""
    echo "🔗 GitHub Remote Setup"
    echo "----------------------"
    echo "Choose deployment method:"
    echo "1) GitHub CLI (gh) - Recommended"
    echo "2) Manual (you create repo on GitHub)"
    read -p "Enter choice [1-2]: " choice

    case $choice in
        1)
            if command -v gh &> /dev/null; then
                echo "📡 Using GitHub CLI..."
                gh auth status || gh auth login
                gh repo create cv-landing-page --public --source=. --remote=origin --push
                echo "✅ Repository created and pushed!"
            else
                echo "❌ GitHub CLI not found. Install it with:"
                echo "   macOS: brew install gh"
                echo "   Linux: sudo apt install gh"
                exit 1
            fi
            ;;
        2)
            echo ""
            echo "📝 Manual Setup Instructions:"
            echo "1. Go to https://github.com/new"
            echo "2. Repository name: cv-landing-page"
            echo "3. Make it Public"
            echo "4. Don't initialize with README"
            echo "5. Create repository"
            echo ""
            read -p "Press Enter when you've created the repository..."

            read -p "Enter your GitHub username: " username
            git remote add origin "https://github.com/$username/cv-landing-page.git"
            echo "✅ Remote added"
            ;;
        *)
            echo "❌ Invalid choice"
            exit 1
            ;;
    esac
else
    echo "✅ Git remote already configured"
fi

# Stage all files
echo ""
echo "📦 Staging files..."
git add .

# Check if there are changes to commit
if git diff --cached --quiet; then
    echo "ℹ️  No changes to commit"
else
    echo "💾 Creating commit..."
    git commit -m "feat: terminal portfolio with TokyoNight theme

- Retro 90s terminal aesthetic with CRT effects
- TokyoNight color palette
- MLOps, AI Infrastructure, and Unix/Solaris skills
- Vim and tmux status bars
- Fully responsive design

Co-Authored-By: Claude Sonnet 4.5 <noreply@anthropic.com>"
    echo "✅ Commit created"
fi

# Push to GitHub
echo ""
echo "🚀 Pushing to GitHub..."
if git push -u origin main; then
    echo "✅ Successfully pushed to GitHub!"
else
    echo "⚠️  Push failed. Trying force push (this will overwrite remote)..."
    read -p "Force push? This will overwrite remote changes [y/N]: " confirm
    if [ "$confirm" = "y" ] || [ "$confirm" = "Y" ]; then
        git push -u origin main --force
        echo "✅ Force pushed to GitHub"
    else
        echo "❌ Push cancelled"
        exit 1
    fi
fi

# Get repository info
username=$(git remote get-url origin | sed 's/.*github.com[:/]\(.*\)\/.*/\1/')
repo=$(git remote get-url origin | sed 's/.*\/\(.*\)\.git/\1/')

echo ""
echo "🎉 Deployment Complete!"
echo "======================="
echo ""
echo "📍 Your repository: https://github.com/$username/$repo"
echo "🌐 GitHub Pages URL: https://$username.github.io/$repo/"
echo ""
echo "⚙️  Next Steps:"
echo "1. Enable GitHub Pages:"
echo "   https://github.com/$username/$repo/settings/pages"
echo "   - Source: main branch, / (root)"
echo "   - Click Save"
echo ""
echo "2. Wait 2-3 minutes for deployment"
echo ""
echo "3. Buy your domain (recommendations):"
echo "   - gonzaloacosta.dev (~\$12-15/year) ⭐ Best for developers"
echo "   - gonzaloacosta.cloud (~\$8-25/year) ☁️ Great for cloud"
echo "   - gonzaloacosta.com (~\$10-20/year) 🌍 Most recognized"
echo ""
echo "   Registrars:"
echo "   - Cloudflare: https://www.cloudflare.com/products/registrar/"
echo "   - Namecheap: https://www.namecheap.com/"
echo "   - Porkbun: https://porkbun.com/"
echo ""
echo "4. Configure custom domain:"
echo "   - See DEPLOYMENT.md for detailed DNS setup"
echo ""
echo "📖 Full guide: See DEPLOYMENT.md in this directory"
echo ""
echo "🎊 Your terminal portfolio is ready to go live!"
