# Terraform Cloudflare Configuration

Infrastructure as Code for deploying gonzaloacosta.me on Cloudflare with GitHub Pages.

## Prerequisites

1. **Cloudflare Account**
   - Domain `gonzaloacosta.me` added to Cloudflare
   - API Token with permissions:
     - Zone → DNS (Edit)
     - Zone → Zone Settings (Edit)
     - Zone → Zone (Read)
     - Zone → Page Rules (Edit)
     - Account → Account Rulesets (Edit)
     - Account → Account Settings (Read)
   - **See [CLOUDFLARE-TOKEN-SETUP.md](CLOUDFLARE-TOKEN-SETUP.md) for detailed instructions**

2. **Terraform Installed**
   ```bash
   brew install terraform  # macOS
   # or download from https://www.terraform.io/downloads
   ```

3. **GitHub Repository**
   - Repository: `gonzaloacosta/me`
   - GitHub Pages enabled
   - CNAME file in repository root

## Setup

### 1. Get Cloudflare API Token

**⚠️ IMPORTANT**: Your API token needs specific permissions to work with this Terraform configuration.

**Quick instructions:**
1. Login to Cloudflare Dashboard: https://dash.cloudflare.com/profile/api-tokens
2. Click **Create Token** → **Create Custom Token**
3. Add these permissions:
   - Zone → Zone Settings → Edit
   - Zone → Zone → Read
   - Zone → DNS → Edit
   - Zone → Page Rules → Edit
   - Account → Account Rulesets → Edit
   - Account → Account Settings → Read
4. Set Zone Resources: Include → Specific zone → `gonzaloacosta.me`
5. Set Account Resources: Include → Your account
6. Click **Continue to summary** → **Create Token**
7. Copy the token (you'll only see it once)

**📖 For detailed step-by-step instructions with troubleshooting, see:**
**[CLOUDFLARE-TOKEN-SETUP.md](CLOUDFLARE-TOKEN-SETUP.md)**

### 2. Get Zone ID

1. In Cloudflare Dashboard, select your domain
2. In Overview tab, scroll to **API** section
3. Copy **Zone ID**

### 3. Configure Terraform

```bash
cd terraform/

# Copy example variables file
cp terraform.tfvars.example terraform.tfvars

# Edit terraform.tfvars with your values
nano terraform.tfvars
```

Add your Cloudflare API token:
```hcl
cloudflare_api_token = "your-actual-token-here"
domain_name          = "gonzaloacosta.me"
github_username      = "gonzaloacosta.github.io"
```

### 4. Initialize Terraform

```bash
terraform init
```

This downloads the Cloudflare provider and initializes the backend.

### 5. Preview Changes

```bash
terraform plan
```

Review the resources that will be created:
- 4 A records (root domain → GitHub Pages IPv4)
- 4 AAAA records (root domain → GitHub Pages IPv6)
- 1 CNAME record (www → gonzaloacosta.github.io)
- Zone settings (SSL, security, performance)
- Page rules (www redirect, caching)
- Security headers ruleset

### 6. Apply Configuration

```bash
terraform apply
```

Type `yes` when prompted. This will:
- Create DNS records pointing to GitHub Pages
- Configure SSL/TLS (Full mode, TLS 1.2+)
- Enable security headers
- Set up page rules for redirects and caching
- Optimize performance (Brotli, minify, HTTP/3)

### 7. Verify Deployment

```bash
# Check outputs
terraform output

# Check DNS propagation
dig gonzaloacosta.me
dig www.gonzaloacosta.me

# Test HTTPS
curl -I https://gonzaloacosta.me
```

## GitHub Actions Setup

The repository uses GitHub Actions for automatic deployment. You need to add these secrets:

### Add GitHub Secrets

1. Go to repository **Settings** → **Secrets and variables** → **Actions**
2. Add **New repository secret**:
   - Name: `CLOUDFLARE_ZONE_ID`
   - Value: Your Cloudflare Zone ID (from step 2 above)
3. Add another secret:
   - Name: `CLOUDFLARE_API_TOKEN`
   - Value: Your Cloudflare API token

### How It Works

On every push to `main` branch:
1. GitHub Pages deploys the site
2. Cloudflare cache is automatically purged
3. Changes are live within seconds

## DNS Configuration

The Terraform configuration creates these DNS records:

```
gonzaloacosta.me        A      185.199.108.153  (proxied)
gonzaloacosta.me        A      185.199.109.153  (proxied)
gonzaloacosta.me        A      185.199.110.153  (proxied)
gonzaloacosta.me        A      185.199.111.153  (proxied)
gonzaloacosta.me        AAAA   2606:50c0:8000::153  (proxied)
gonzaloacosta.me        AAAA   2606:50c0:8001::153  (proxied)
gonzaloacosta.me        AAAA   2606:50c0:8002::153  (proxied)
gonzaloacosta.me        AAAA   2606:50c0:8003::153  (proxied)
www.gonzaloacosta.me    CNAME  gonzaloacosta.github.io  (proxied)
```

**Note**: All records are proxied through Cloudflare for:
- CDN caching
- DDoS protection
- SSL/TLS termination
- Security headers
- Performance optimizations

## Security Features

Configured by Terraform:

- **SSL/TLS**: Full (strict) mode, TLS 1.2 minimum, TLS 1.3 enabled
- **HTTPS**: Always use HTTPS, automatic HTTPS rewrites
- **Headers**: X-Content-Type-Options, X-Frame-Options, X-XSS-Protection, Referrer-Policy, Permissions-Policy
- **Security Level**: Medium (challenge suspected threats)
- **Browser Integrity Check**: Enabled

## Performance Optimizations

- **HTTP/3**: Enabled (QUIC protocol)
- **Brotli**: Compression enabled
- **Minify**: HTML, CSS, JS minification
- **Caching**: Cache everything with edge TTL 2h, browser TTL 30min
- **IPv6**: Enabled
- **Always Online**: Enabled (serves cached version if origin down)

## Page Rules

1. **www → root redirect** (Priority 1)
   - `www.gonzaloacosta.me/*` → `https://gonzaloacosta.me/$1` (301)

2. **Cache Everything** (Priority 2)
   - `gonzaloacosta.me/*`
   - Edge cache TTL: 2 hours
   - Browser cache TTL: 30 minutes

## Updating Configuration

1. Edit `.tf` files as needed
2. Preview changes:
   ```bash
   terraform plan
   ```
3. Apply changes:
   ```bash
   terraform apply
   ```

## Destroying Resources

To remove all Cloudflare resources (DNS, settings, rules):

```bash
terraform destroy
```

**Warning**: This will delete all DNS records and settings. Your domain will stop working.

## Troubleshooting

### "Error: Unauthorized to access requested resource (9109)"

This error means your API token is missing required permissions.

**Quick fix:**
1. Create a new API token with ALL required permissions (see step 1 above)
2. Update `terraform.tfvars` with the new token
3. Run `terraform plan` to verify

**Required permissions checklist:**
- [ ] Zone → Zone Settings → Edit
- [ ] Zone → Zone → Read
- [ ] Zone → DNS → Edit
- [ ] Zone → Page Rules → Edit
- [ ] Account → Account Rulesets → Edit
- [ ] Account → Account Settings → Read

**See [CLOUDFLARE-TOKEN-SETUP.md](CLOUDFLARE-TOKEN-SETUP.md) for detailed instructions.**

### "Error: Invalid Cloudflare API token"
- Verify token has correct permissions (see above)
- Check token hasn't expired
- Ensure `terraform.tfvars` has correct token
- Test token: `curl -X GET "https://api.cloudflare.com/client/v4/zones" -H "Authorization: Bearer YOUR_TOKEN"`

### "Error: Zone not found"
- Verify domain is added to your Cloudflare account
- Check `domain_name` in `terraform.tfvars` matches exactly

### DNS not resolving
- DNS changes can take up to 24-48 hours to propagate globally
- Check nameservers: `dig NS gonzaloacosta.me`
- Verify Cloudflare nameservers are configured at your registrar

### GitHub Pages not loading
- Ensure CNAME file exists in repository root
- Check GitHub Pages settings in repository
- Verify repository is public (or GitHub Pro for private repos)
- Check GitHub Actions workflow completed successfully

### Cloudflare cache not purging
- Verify GitHub secrets are set correctly
- Check GitHub Actions logs for errors
- Manually purge cache in Cloudflare Dashboard

## Files

```
terraform/
├── .gitignore                  # Ignore state and variable files
├── README.md                   # This file
├── CLOUDFLARE-TOKEN-SETUP.md   # Detailed token setup guide
├── main.tf                     # Main configuration
├── variables.tf                # Input variables
├── outputs.tf                  # Output values
├── terraform.tfvars.example    # Example variables file
└── terraform.tfvars            # Your actual values (gitignored)
```

## Resources

- [Cloudflare Terraform Provider](https://registry.terraform.io/providers/cloudflare/cloudflare/latest/docs)
- [GitHub Pages Custom Domain](https://docs.github.com/en/pages/configuring-a-custom-domain-for-your-github-pages-site)
- [Cloudflare DNS](https://developers.cloudflare.com/dns/)
- [GitHub Pages IPs](https://docs.github.com/en/pages/configuring-a-custom-domain-for-your-github-pages-site/managing-a-custom-domain-for-your-github-pages-site#configuring-an-apex-domain)
