# Cloudflare + GitHub Pages Deployment Guide

Complete guide to deploy gonzaloacosta.me using GitHub Pages with Cloudflare DNS, CDN, and security.

## Architecture

```
┌──────────────┐      ┌──────────────┐      ┌──────────────┐
│   Visitor    │─────▶│  Cloudflare  │─────▶│ GitHub Pages │
│              │◀─────│   CDN/Proxy  │◀─────│              │
└──────────────┘      └──────────────┘      └──────────────┘
                             │
                             ▼
                      ┌──────────────┐
                      │   Features   │
                      │──────────────│
                      │ • SSL/TLS    │
                      │ • DDoS       │
                      │ • Firewall   │
                      │ • Cache      │
                      │ • Minify     │
                      │ • HTTP/3     │
                      └──────────────┘
```

## Prerequisites

- [x] Domain purchased: gonzaloacosta.me
- [x] Cloudflare account with domain added
- [x] GitHub account
- [x] Git installed locally
- [x] Terraform installed (optional, for automation)

## Step-by-Step Deployment

### Part 1: GitHub Repository Setup

#### 1. Create/Verify Repository

```bash
cd ~/github/gonzaloacosta/cv-landing-page

# Initialize if not already a git repo
git init

# Add all files
git add .

# Initial commit
git commit -m "feat: initial portfolio setup with TokyoNight and Synthwave themes"

# Create repository on GitHub (if not exists)
gh repo create gonzaloacosta/cv-landing-page --public --source=. --remote=origin

# Push to GitHub
git push -u origin main
```

#### 2. Enable GitHub Pages

**Option A: Using GitHub CLI**
```bash
gh api repos/gonzaloacosta/cv-landing-page/pages -f source[branch]=main -f source[path]=/
```

**Option B: Via GitHub Web Interface**
1. Go to repository: https://github.com/gonzaloacosta/cv-landing-page
2. **Settings** → **Pages**
3. Under **Source**:
   - Branch: `main`
   - Folder: `/ (root)`
4. Click **Save**
5. Wait ~1 minute for deployment

#### 3. Verify GitHub Pages Deployment

```bash
# Check deployment status
gh api repos/gonzaloacosta/cv-landing-page/pages

# Visit temporary URL
open https://gonzaloacosta.github.io/cv-landing-page/
```

### Part 2: Cloudflare DNS Configuration

#### Option A: Using Terraform (Recommended)

```bash
cd terraform/

# Copy example config
cp terraform.tfvars.example terraform.tfvars

# Edit with your Cloudflare API token
nano terraform.tfvars

# Initialize Terraform
terraform init

# Preview changes
terraform plan

# Apply configuration
terraform apply
```

See `terraform/README.md` for detailed Terraform instructions.

#### Option B: Manual Configuration

1. **Get Cloudflare API Token**
   - Login to [Cloudflare Dashboard](https://dash.cloudflare.com)
   - Profile → API Tokens → Create Token
   - Use template: "Edit zone DNS"
   - Copy token

2. **Add DNS Records**

   In Cloudflare Dashboard → gonzaloacosta.me → DNS → Records:

   **A Records** (add all 4):
   ```
   Type: A
   Name: @
   IPv4 address: 185.199.108.153
   Proxy status: Proxied
   TTL: Auto

   Repeat for:
   - 185.199.109.153
   - 185.199.110.153
   - 185.199.111.153
   ```

   **AAAA Records** (add all 4):
   ```
   Type: AAAA
   Name: @
   IPv6 address: 2606:50c0:8000::153
   Proxy status: Proxied
   TTL: Auto

   Repeat for:
   - 2606:50c0:8001::153
   - 2606:50c0:8002::153
   - 2606:50c0:8003::153
   ```

   **CNAME Record**:
   ```
   Type: CNAME
   Name: www
   Target: gonzaloacosta.github.io
   Proxy status: Proxied
   TTL: Auto
   ```

3. **Configure SSL/TLS**

   Cloudflare Dashboard → SSL/TLS:
   - **Overview**: Set mode to "Full"
   - **Edge Certificates**:
     - Always Use HTTPS: On
     - Automatic HTTPS Rewrites: On
     - Minimum TLS Version: 1.2
     - TLS 1.3: On

4. **Configure Security**

   Cloudflare Dashboard → Security:
   - **Settings**:
     - Security Level: Medium
     - Browser Integrity Check: On
     - Challenge Passage: 30 minutes

5. **Configure Performance**

   Cloudflare Dashboard → Speed → Optimization:
   - **Auto Minify**: Enable HTML, CSS, JavaScript
   - **Brotli**: On
   - **HTTP/3 (with QUIC)**: On
   - **0-RTT Connection Resumption**: On

6. **Add Page Rules**

   Cloudflare Dashboard → Rules → Page Rules:

   **Rule 1: WWW to Root Redirect**
   ```
   URL: www.gonzaloacosta.me/*
   Settings:
   - Forwarding URL: 301 Permanent Redirect
   - Destination URL: https://gonzaloacosta.me/$1
   ```

   **Rule 2: Cache Everything**
   ```
   URL: gonzaloacosta.me/*
   Settings:
   - Cache Level: Cache Everything
   - Edge Cache TTL: 2 hours
   - Browser Cache TTL: 30 minutes
   ```

7. **Add Security Headers**

   Cloudflare Dashboard → Rules → Transform Rules → Modify Response Header:

   Create rule "Security Headers":
   ```
   When incoming requests match: All incoming requests

   Then:
   - Set static: X-Content-Type-Options = nosniff
   - Set static: X-Frame-Options = SAMEORIGIN
   - Set static: X-XSS-Protection = 1; mode=block
   - Set static: Referrer-Policy = strict-origin-when-cross-origin
   - Set static: Permissions-Policy = geolocation=(), microphone=(), camera=()
   ```

### Part 3: GitHub Configuration

#### 1. Configure Custom Domain in GitHub

```bash
# Add CNAME file to repository root (already created)
echo "gonzaloacosta.me" > CNAME

git add CNAME
git commit -m "feat: add custom domain configuration"
git push
```

**Or via GitHub Web Interface:**
1. Go to repository Settings → Pages
2. Under **Custom domain**, enter: `gonzaloacosta.me`
3. Click **Save**
4. Wait for DNS check (can take a few minutes)
5. ✓ Enable **Enforce HTTPS** (after DNS check passes)

#### 2. Add GitHub Secrets for Actions

The `.github/workflows/deploy.yml` needs these secrets:

```bash
# Using GitHub CLI
gh secret set CLOUDFLARE_ZONE_ID --body "your-zone-id-here"
gh secret set CLOUDFLARE_API_TOKEN --body "your-api-token-here"
```

**Or via GitHub Web Interface:**
1. Repository → Settings → Secrets and variables → Actions
2. Click **New repository secret**
   - Name: `CLOUDFLARE_ZONE_ID`
   - Value: (get from Cloudflare Dashboard → domain → Overview → Zone ID)
3. Click **New repository secret**
   - Name: `CLOUDFLARE_API_TOKEN`
   - Value: (your Cloudflare API token)

#### 3. Verify GitHub Actions Workflow

```bash
# Trigger deployment manually
gh workflow run deploy.yml

# Check workflow status
gh run list

# View logs
gh run view
```

### Part 4: Verification

#### 1. DNS Propagation

```bash
# Check A records
dig gonzaloacosta.me +short

# Check AAAA records
dig gonzaloacosta.me AAAA +short

# Check CNAME
dig www.gonzaloacosta.me +short

# Check nameservers
dig NS gonzaloacosta.me +short
```

Expected output:
```
# A records (Cloudflare IPs, not GitHub IPs - because proxied)
104.xxx.xxx.xxx
172.xxx.xxx.xxx

# CNAME
gonzaloacosta.github.io
```

#### 2. HTTPS & SSL

```bash
# Check HTTPS works
curl -I https://gonzaloacosta.me

# Check SSL certificate
openssl s_client -connect gonzaloacosta.me:443 -servername gonzaloacosta.me
```

Should show:
- Status: `200 OK`
- Server: `cloudflare`
- Strict-Transport-Security header
- X-Content-Type-Options header

#### 3. Security Headers

```bash
curl -I https://gonzaloacosta.me | grep -E 'X-|Referrer|Permissions'
```

Should include:
```
x-content-type-options: nosniff
x-frame-options: SAMEORIGIN
x-xss-protection: 1; mode=block
referrer-policy: strict-origin-when-cross-origin
permissions-policy: geolocation=(), microphone=(), camera=()
```

#### 4. Performance Check

```bash
# Check HTTP/3 support
curl -I --http3 https://gonzaloacosta.me

# Check Brotli compression
curl -H "Accept-Encoding: br" -I https://gonzaloacosta.me
```

#### 5. WWW Redirect

```bash
# Should redirect to non-www
curl -I https://www.gonzaloacosta.me
```

Should show:
- Status: `301 Moved Permanently`
- Location: `https://gonzaloacosta.me/`

### Part 5: Testing Deployment Workflow

#### 1. Make a Change

```bash
# Edit index.html
nano index.html

# Commit and push
git add index.html
git commit -m "feat: update contact information"
git push
```

#### 2. Watch Deployment

```bash
# Monitor GitHub Actions
gh run watch

# Check Cloudflare cache purge in logs
gh run view --log
```

#### 3. Verify Changes Live

```bash
# Wait ~30 seconds after workflow completes
curl https://gonzaloacosta.me | grep "your-change"

# Or open in browser
open https://gonzaloacosta.me
```

## Troubleshooting

### DNS Not Resolving

```bash
# Check if nameservers are correct at registrar
dig NS gonzaloacosta.me

# Should show Cloudflare nameservers:
# something.ns.cloudflare.com
```

**Fix**: Update nameservers at your domain registrar to Cloudflare's nameservers.

### SSL Certificate Error

**Symptoms**: Browser shows "Not Secure" or certificate error

**Fix**:
1. Cloudflare Dashboard → SSL/TLS → Overview
2. Ensure mode is "Full" (not "Flexible")
3. Wait 5-10 minutes for certificate provisioning
4. In GitHub Pages settings, ensure "Enforce HTTPS" is checked

### GitHub Pages 404

**Fix**:
1. Verify CNAME file exists in repository root
2. Check GitHub Pages settings show custom domain
3. Ensure repository is public
4. Check deployment completed successfully

### Cloudflare Cache Not Purging

**Symptoms**: Changes pushed but not visible

**Fix**:
```bash
# Manual cache purge via API
curl -X POST "https://api.cloudflare.com/client/v4/zones/YOUR_ZONE_ID/purge_cache" \
  -H "Authorization: Bearer YOUR_API_TOKEN" \
  -H "Content-Type: application/json" \
  --data '{"purge_everything":true}'

# Or via Cloudflare Dashboard
# Caching → Configuration → Purge Everything
```

### GitHub Actions Failing

**Fix**:
```bash
# Check workflow logs
gh run view --log

# Verify secrets are set
gh secret list

# Re-add secrets if needed
gh secret set CLOUDFLARE_ZONE_ID
gh secret set CLOUDFLARE_API_TOKEN
```

## Monitoring

### Check Site Status

```bash
# Quick health check
curl -o /dev/null -s -w "Status: %{http_code}\nTime: %{time_total}s\n" https://gonzaloacosta.me
```

### Cloudflare Analytics

View in Cloudflare Dashboard:
- **Analytics & Logs** → **Traffic**: Page views, unique visitors, bandwidth
- **Analytics & Logs** → **Performance**: Response time, cache hit ratio
- **Security** → **Events**: Threats blocked, challenge solve rate

### GitHub Pages Usage

```bash
# Check GitHub Pages info
gh api repos/gonzaloacosta/cv-landing-page/pages
```

## Maintenance

### Update GitHub Pages IPs

GitHub occasionally updates their IP addresses. Check:
- https://docs.github.com/en/pages/configuring-a-custom-domain-for-your-github-pages-site/managing-a-custom-domain-for-your-github-pages-site#configuring-an-apex-domain

**If IPs change:**

```bash
# Using Terraform
cd terraform/
nano variables.tf  # Update github_pages_ips
terraform plan
terraform apply

# Or manually update DNS records in Cloudflare Dashboard
```

### Rotate Cloudflare API Token

```bash
# Create new token in Cloudflare Dashboard
# Update GitHub secret
gh secret set CLOUDFLARE_API_TOKEN --body "new-token"

# Update Terraform
nano terraform/terraform.tfvars
terraform plan
terraform apply
```

## Performance Optimization

### Enable Additional Cloudflare Features

1. **Argo Smart Routing** (paid): Speed up dynamic content
2. **Cloudflare Images** (paid): Optimize images
3. **Zaraz** (free): Faster third-party scripts
4. **Load Balancing** (paid): Multi-origin failover

### Pre-generate Compressed Assets

```bash
# Generate Brotli-compressed versions
brotli -q 11 index.html -o index.html.br
brotli -q 11 index-synthwave.html -o index-synthwave.html.br

# Commit compressed versions
git add *.br
git commit -m "perf: add pre-compressed Brotli assets"
git push
```

## Costs

| Service | Cost |
|---------|------|
| GitHub Pages | Free (public repo) |
| Cloudflare Free Plan | Free |
| Domain (gonzaloacosta.me) | ~$10-15/year |
| **Total** | **~$10-15/year** |

## Resources

- [GitHub Pages Documentation](https://docs.github.com/en/pages)
- [Cloudflare DNS Documentation](https://developers.cloudflare.com/dns/)
- [Cloudflare Page Rules](https://developers.cloudflare.com/rules/page-rules/)
- [Terraform Cloudflare Provider](https://registry.terraform.io/providers/cloudflare/cloudflare/latest/docs)

## Next Steps

1. ✅ Deploy to GitHub Pages
2. ✅ Configure Cloudflare DNS
3. ✅ Enable HTTPS
4. ✅ Set up automated deployment
5. ⬜ Add analytics (Google Analytics, Plausible, etc.)
6. ⬜ Set up monitoring (UptimeRobot, StatusCake)
7. ⬜ Configure email forwarding (Cloudflare Email Routing)
8. ⬜ Add sitemap.xml for SEO
9. ⬜ Submit to search engines

---

**Deployed**: https://gonzaloacosta.me
**Repository**: https://github.com/gonzaloacosta/cv-landing-page
**Managed by**: Terraform + GitHub Actions
