# 🚀 Deployment Guide - GitHub Pages + Custom Domain

## Step 1: Push to GitHub

### Initial Setup
```bash
cd ~/github/gonzaloacosta/cv-landing-page

# Initialize git repository
git init

# Add all files
git add .

# Create initial commit
git commit -m "feat: initial commit - terminal portfolio with TokyoNight theme

- Retro 90s terminal aesthetic with CRT effects
- TokyoNight color palette
- MLOps, AI Infrastructure, and Unix/Solaris skills
- Vim and tmux status bars
- ASCII art banner with proper Unicode rendering
- Fully responsive design
- Boot sequence animation
"
# Rename branch to main
git branch -M main
```

### Create GitHub Repository

**Option A: Via GitHub CLI (gh)**
```bash
# Install gh if you don't have it
brew install gh  # macOS
# or: sudo apt install gh  # Linux

# Login to GitHub
gh auth login

# Create repo and push
gh repo create cv-landing-page --public --source=. --remote=origin --push
```

**Option B: Via Web Interface**
1. Go to https://github.com/new
2. Repository name: `cv-landing-page`
3. Set to **Public**
4. **Don't** initialize with README (you already have files)
5. Click "Create repository"

Then push your code:
```bash
git remote add origin https://github.com/gonzaloacosta/cv-landing-page.git
git push -u origin main
```

---

## Step 2: Enable GitHub Pages

### Via Web Interface
1. Go to your repo: `https://github.com/gonzaloacosta/cv-landing-page`
2. Click **Settings** (top right)
3. Scroll to **Pages** (left sidebar)
4. Under **Source**:
   - Branch: `main`
   - Folder: `/ (root)`
5. Click **Save**

### Your site will be live at:
```
https://gonzaloacosta.github.io/cv-landing-page/
```

Wait 2-3 minutes for deployment. Check deployment status:
- Go to **Actions** tab in your repo
- You'll see "pages build and deployment" workflow

---

## Step 3: Buy Your Domain

### Recommended Registrars

**1. Cloudflare (Best Value - At-Cost Pricing)**
- URL: https://www.cloudflare.com/products/registrar/
- Pricing: Exact wholesale cost, no markup
- Renewals: Never increase price
- Free: SSL, WHOIS privacy, DNS management
- Best for: `.com`, `.dev`, `.io`, `.ai`

**2. Namecheap (Good Balance)**
- URL: https://www.namecheap.com/
- Free WHOIS privacy
- Good prices on most TLDs
- Easy to use interface

**3. Porkbun (Cheapest for many TLDs)**
- URL: https://porkbun.com/
- Often cheapest prices
- Free WHOIS privacy
- Good for: `.dev`, `.cloud`, `.me`

### Domain Recommendations for You

**Top Choice:**
- **gonzaloacosta.dev** (~$12-15/year)
  - Perfect for developers
  - Professional
  - Good price
  - HTTPS enforced by default

**Alternative Options:**
- **gonzaloacosta.cloud** (~$8-25/year) - Great for cloud engineer
- **gonzaloacosta.com** (~$10-20/year) - Most recognized
- **gonzaloacosta.me** (~$15-25/year) - Personal branding

**Avoid:**
- **gonzaloacosta.ai** ($84-168/year) - Too expensive unless AI-focused

### Purchase Process
1. Go to your chosen registrar
2. Search for `gonzaloacosta` with your preferred extension
3. Add to cart
4. Complete purchase
5. **Important:** Note down your DNS settings location

---

## Step 4: Configure Custom Domain on GitHub

### A. Add Domain to GitHub Pages

1. Go to your repo **Settings** → **Pages**
2. Under **Custom domain**, enter your domain:
   ```
   gonzaloacosta.dev
   # or
   www.gonzaloacosta.dev
   ```
3. Click **Save**
4. GitHub will create a `CNAME` file in your repo
5. **Enable "Enforce HTTPS"** (wait a few minutes after DNS is configured)

### B. Configure DNS at Your Registrar

You have two options: **Apex domain** or **www subdomain**

#### Option 1: Apex Domain (gonzaloacosta.dev) - Recommended

Add these DNS records at your registrar:

```
Type    Name    Value                           TTL
A       @       185.199.108.153                 3600
A       @       185.199.109.153                 3600
A       @       185.199.110.153                 3600
A       @       185.199.111.153                 3600
AAAA    @       2606:50c0:8000::153            3600
AAAA    @       2606:50c0:8001::153            3600
AAAA    @       2606:50c0:8002::153            3600
AAAA    @       2606:50c0:8003::153            3600
```

#### Option 2: WWW Subdomain (www.gonzaloacosta.dev)

```
Type    Name    Value                                   TTL
CNAME   www     gonzaloacosta.github.io                 3600
```

#### Option 3: Both (Apex + WWW with redirect)

Set up apex domain (Option 1), then add:
```
Type    Name    Value                                   TTL
CNAME   www     gonzaloacosta.github.io                 3600
```

In GitHub Pages settings, use apex domain (`gonzaloacosta.dev`) - GitHub will automatically redirect www.

---

## Step 5: DNS Configuration by Registrar

### Cloudflare
1. Log into Cloudflare dashboard
2. Click on your domain
3. Go to **DNS** → **Records**
4. Add the A/AAAA records above
5. **Important:** Set Proxy status to "DNS only" (grey cloud)
   - Orange cloud = Cloudflare proxy (breaks GitHub Pages)
   - Grey cloud = DNS only (required for GitHub Pages)
6. SSL/TLS mode: **Full** (not Flexible)

### Namecheap
1. Log into Namecheap
2. Go to **Domain List** → Click **Manage**
3. **Advanced DNS** tab
4. Add the A/AAAA records
5. Remove any default parking records

### Porkbun
1. Log into Porkbun
2. Click on domain → **DNS**
3. Add the A/AAAA records
4. Delete default forwarding records

### Google Domains / Squarespace
1. Go to **DNS** settings
2. Add **Custom records**
3. Add the A/AAAA records

---

## Step 6: Verify Configuration

### Check DNS Propagation (takes 5 minutes to 48 hours)

```bash
# Check A records
dig gonzaloacosta.dev +short
# Should show GitHub Pages IPs:
# 185.199.108.153
# 185.199.109.153
# 185.199.110.153
# 185.199.111.153

# Check CNAME (if using www)
dig www.gonzaloacosta.dev +short
# Should show: gonzaloacosta.github.io

# Check from different locations
https://www.whatsmydns.net/#A/gonzaloacosta.dev
```

### Test Your Site

1. Wait 5-10 minutes after DNS changes
2. Visit your domain: `https://gonzaloacosta.dev`
3. Verify HTTPS is working (green lock icon)
4. Enable "Enforce HTTPS" in GitHub Pages settings

---

## Step 7: Optional Enhancements

### A. Add Google Analytics

Add before `</head>` in `index.html`:

```html
<!-- Google Analytics -->
<script async src="https://www.googletagmanager.com/gtag/js?id=G-XXXXXXXXXX"></script>
<script>
  window.dataLayer = window.dataLayer || [];
  function gtag(){dataLayer.push(arguments);}
  gtag('js', new Date());
  gtag('config', 'G-XXXXXXXXXX');
</script>
```

### B. Add SEO Meta Tags

Already included, but verify these in `<head>`:

```html
<meta name="description" content="Gonzalo Acosta - DevOps Engineer, Cloud Architect, MLOps Specialist based in Barcelona. Expert in Kubernetes, AWS, AI Infrastructure, and Unix systems.">
<meta name="keywords" content="DevOps, Cloud Architecture, Kubernetes, MLOps, AI Infrastructure, Barcelona, Solaris, Unix">
<meta property="og:title" content="Gonzalo Acosta - DevOps Engineer & Cloud Architect">
<meta property="og:description" content="Terminal-style portfolio showcasing 10+ years of DevOps experience">
<meta property="og:url" content="https://gonzaloacosta.dev">
<meta property="og:type" content="website">
```

### C. Add robots.txt

Create `robots.txt` in root:
```
User-agent: *
Allow: /

Sitemap: https://gonzaloacosta.dev/sitemap.xml
```

### D. Create sitemap.xml

```xml
<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
  <url>
    <loc>https://gonzaloacosta.dev</loc>
    <lastmod>2026-01-19</lastmod>
    <changefreq>monthly</changefreq>
    <priority>1.0</priority>
  </url>
</urlset>
```

---

## Troubleshooting

### Issue: "Domain is improperly configured"

**Fix:**
- Wait 24 hours for DNS propagation
- Verify A records point to correct GitHub IPs
- Remove CNAME if using apex domain
- Check for conflicting DNS records

### Issue: "Certificate not yet created"

**Fix:**
- Wait 24 hours after DNS propagation
- Disable "Enforce HTTPS", wait 1 hour, re-enable
- Verify DNS is fully propagated

### Issue: 404 Page Not Found

**Fix:**
- Ensure `index.html` is in root directory
- Check GitHub Actions for build errors
- Verify branch is set to `main` in Pages settings

### Issue: HTTPS doesn't work

**Fix:**
- Wait for GitHub to provision SSL certificate (can take 24h)
- Ensure DNS is correctly configured
- Try disabling and re-enabling HTTPS enforcement

### Issue: CSS/JS not loading

**Fix:**
- Check browser console for errors
- Verify all asset paths are relative (not absolute)
- Hard refresh: Ctrl+F5 (Windows) or Cmd+Shift+R (Mac)

---

## Quick Reference

### GitHub Pages IPs (Updated 2026)
```
185.199.108.153
185.199.109.153
185.199.110.153
185.199.111.153
```

### IPv6 (Optional but recommended)
```
2606:50c0:8000::153
2606:50c0:8001::153
2606:50c0:8002::153
2606:50c0:8003::153
```

### Useful Commands
```bash
# Update your site
git add .
git commit -m "update: description of changes"
git push

# Check git remote
git remote -v

# View GitHub Pages deployment
gh browse --settings

# Check DNS propagation
dig +short gonzaloacosta.dev
```

---

## Cost Summary

### Annual Costs
- **Domain**: $10-25/year (depends on TLD)
- **GitHub Pages**: FREE
- **SSL Certificate**: FREE (via GitHub)
- **DNS**: FREE (included with domain)
- **Hosting**: FREE (GitHub Pages)

**Total: $10-25/year** (just the domain!)

---

## Maintenance

### Regular Updates
```bash
# Monthly or when you update content
cd ~/github/gonzaloacosta/cv-landing-page
git add .
git commit -m "update: monthly content refresh"
git push
```

### Domain Renewal
- Set calendar reminder 1 month before expiration
- Enable auto-renewal at your registrar
- Keep payment method up to date

---

## Next Steps

1. ✅ Push code to GitHub
2. ✅ Enable GitHub Pages
3. ✅ Buy domain (gonzaloacosta.dev recommended)
4. ✅ Configure DNS
5. ✅ Wait for DNS propagation (5 min - 24 hours)
6. ✅ Enable HTTPS
7. ✅ Share your portfolio! 🎉

---

## Resources

- [GitHub Pages Documentation](https://docs.github.com/en/pages)
- [Custom Domain Configuration](https://docs.github.com/en/pages/configuring-a-custom-domain-for-your-github-pages-site)
- [DNS Checker Tool](https://www.whatsmydns.net/)
- [SSL Checker](https://www.sslshopper.com/ssl-checker.html)

---

**Questions?** Check GitHub Pages status: https://www.githubstatus.com/

Good luck with your deployment! 🚀
