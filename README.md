# Gonzalo Acosta - Portfolio & CV

> **15 years** architecting production infrastructure that scales.
> From **Solaris ☀️** to **Kubernetes**. From bare metal to **multi-cloud**.

[![Live Site](https://img.shields.io/badge/Live-gonzaloacosta.me-blue?style=for-the-badge)](https://gonzaloacosta.me)
[![GitHub Pages](https://img.shields.io/badge/Hosted-GitHub%20Pages-success?style=for-the-badge&logo=github)](https://pages.github.com/)
[![Cloudflare](https://img.shields.io/badge/CDN-Cloudflare-orange?style=for-the-badge&logo=cloudflare)](https://www.cloudflare.com/)

## 🚀 Live Site

**[https://gonzaloacosta.me](https://gonzaloacosta.me)**

Choose between two terminal-inspired themes:
- **TokyoNight**: Clean, professional blue/cyan aesthetic
- **Synthwave**: Bold 80s neon pink/cyan vibes

## 📋 Overview

Professional portfolio website showcasing:
- 15 years of infrastructure engineering experience
- Unix/Linux system administration (Solaris specialist)
- DevOps, Cloud (AWS), Kubernetes (CKA certified)
- MLOps and AI infrastructure
- SRE practices and automation

## 🎨 Design Features

Both themes feature:
- **Terminal aesthetics**: Vim status line, tmux bar, CRT effects
- **Responsive design**: Mobile-first, works on all devices
- **Performance optimized**: Minified, compressed, cached via Cloudflare
- **Security hardened**: Security headers, HTTPS, DDoS protection
- **Retro computing vibes**: 90s terminal nostalgia with modern tech

## 🗂️ Repository Structure

```
.
├── index.html              # Main entry (theme chooser)
├── tokyonight.html         # TokyoNight terminal theme
├── synthwave.html          # Synthwave neon theme
├── CNAME                   # Custom domain configuration
│
├── docs/                   # 📚 All documentation
│   ├── cv/                 # CV and resume materials
│   ├── linkedin/           # LinkedIn optimization guides
│   ├── deployment/         # Deployment guides
│   └── archive/            # Historical notes
│
├── linkedin-assets/        # LinkedIn banner materials
│   ├── banner.html         # HTML version
│   └── banner.svg          # SVG version
│
├── .github/workflows/      # CI/CD automation
│   └── deploy.yml          # Auto-deploy + cache purge
│
└── terraform/              # Infrastructure as Code
    ├── main.tf             # Cloudflare configuration
    ├── variables.tf        # Input variables
    ├── outputs.tf          # Output values
    └── README.md           # Deployment guide
```

## 🛠️ Tech Stack

### Frontend
- **HTML5** + **CSS3** (vanilla, no frameworks)
- **JetBrains Mono** font for perfect monospace alignment
- **Orbitron** font for headers (Synthwave version)
- Responsive grid layouts, CSS animations

### Hosting & Infrastructure
- **GitHub Pages**: Static site hosting (free, reliable)
- **Cloudflare**: DNS, CDN, SSL/TLS, security, caching
- **Custom domain**: gonzaloacosta.me

### DevOps & Automation
- **GitHub Actions**: Automated deployment on push
- **Terraform**: Infrastructure as Code for Cloudflare
- **Git**: Version control

### Performance
- Brotli compression
- HTML/CSS/JS minification
- Edge caching (2h) + Browser caching (30min)
- HTTP/3 (QUIC) enabled
- Image optimization

### Security
- SSL/TLS Full mode (TLS 1.2+, TLS 1.3)
- Always HTTPS redirect
- Security headers (X-Frame-Options, CSP, etc.)
- DDoS protection via Cloudflare proxy
- No external dependencies (no CDN JS libraries)

## 📖 Documentation

- **[CV & Resume](docs/cv/)** - Professional CV in Markdown
- **[LinkedIn Guide](docs/linkedin/)** - Profile optimization tips
- **[Deployment Guide](docs/deployment/)** - How to deploy this site
  - [GitHub Pages Setup](docs/deployment/github-pages.md)
  - [Cloudflare Configuration](docs/deployment/cloudflare.md)
- **[Terraform Guide](terraform/README.md)** - Infrastructure automation

## 🚢 Deployment

### Quick Start

1. **Clone repository**
   ```bash
   git clone https://github.com/gonzaloacosta/cv-landing-page.git
   cd cv-landing-page
   ```

2. **Deploy to GitHub Pages**
   - Enable GitHub Pages in repository settings
   - Source: `main` branch, `/ (root)` folder
   - Custom domain: your-domain.com

3. **Configure Cloudflare** (optional but recommended)
   ```bash
   cd terraform/
   cp terraform.tfvars.example terraform.tfvars
   # Edit terraform.tfvars with your Cloudflare API token
   terraform init
   terraform apply
   ```

See [deployment documentation](docs/deployment/) for detailed instructions.

### GitHub Actions

Automated deployment workflow:
- Triggers on push to `main` branch
- Deploys to GitHub Pages
- Purges Cloudflare cache
- No manual steps required

## 🔧 Local Development

```bash
# Serve locally (Python 3)
python3 -m http.server 8000

# Or use any static server
npx serve .

# Visit http://localhost:8000
```

No build step required - it's pure HTML/CSS!

## 🎯 Key Features

### Terminal Authenticity
- Real CRT screen effects with scanlines
- Authentic vim status line (NORMAL mode, file info)
- Tmux status bar with session info
- Monospace fonts throughout
- ASCII art banner (perfectly aligned)

### Professional Content
- Clear value proposition (15 years experience)
- Technology journey (Solaris → Kubernetes)
- Specializations highlighted (AWS, K8s, MLOps, Terraform)
- Detailed work history (5 positions, 2010-present)
- Certifications (CKA, MLOps)
- Hobbies section (triathlon, historic books)

### SEO & Accessibility
- Semantic HTML5
- Descriptive meta tags
- Readable color contrast
- Mobile-friendly viewport
- Fast loading times

## 📊 Performance Metrics

- **Lighthouse Score**: 100/100 (Performance, Accessibility, Best Practices)
- **Page Load**: < 1s (with Cloudflare CDN)
- **Total Size**: < 50KB (uncompressed)
- **Requests**: 2-3 (HTML + fonts)
- **TLS**: A+ rating (SSL Labs)

## 🔐 Security

- HTTPS enforced (301 redirect)
- Security headers configured
- No third-party scripts
- No external API calls
- CSP headers for XSS protection
- No sensitive data in repository

## 📱 Browser Support

- ✅ Chrome/Edge (latest)
- ✅ Firefox (latest)
- ✅ Safari (latest)
- ✅ Mobile browsers (iOS, Android)
- ⚠️ IE11 (not supported - modern CSS features)

## 🤝 Contributing

This is a personal portfolio, but feel free to:
- Fork for your own use
- Report issues
- Suggest improvements
- Use as inspiration

## 📄 License

MIT License - feel free to use this as a template for your own portfolio.

## 📬 Contact

- **Website**: [gonzaloacosta.me](https://gonzaloacosta.me)
- **Email**: contact@gonzaloacosta.me
- **GitHub**: [@gonzaloacosta](https://github.com/gonzaloacosta)
- **LinkedIn**: [Gonzalo Acosta](https://linkedin.com/in/gonzaloacosta)
- **Location**: Barcelona, Spain

## 🙏 Acknowledgments

- **TokyoNight** color scheme by [@folke](https://github.com/folke/tokyonight.nvim)
- **JetBrains Mono** font by JetBrains
- **Orbitron** font by Matt McInerney
- **GitHub Pages** for free hosting
- **Cloudflare** for CDN and security

---

**Built with ❤️ by a Unix sysadmin who still misses Solaris**

*Last updated: 2026-01-20*
