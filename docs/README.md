# Documentation

This directory contains all documentation for the gonzaloacosta.me portfolio project.

## 📂 Directory Structure

```
docs/
├── README.md                    # This file
├── cv/                          # CV and resume materials
│   └── CV-Gonzalo-Acosta.md     # Professional CV in Markdown
├── linkedin/                    # LinkedIn optimization
│   ├── banner-guide.md          # Banner creation guide
│   └── improvement-tips.md      # Profile improvement guide
└── deployment/                  # Deployment guides
    └── github-pages.md          # GitHub Pages setup
```

## 📚 Documentation Overview

### CV & Resume ([cv/](cv/))

Professional CV in Markdown format highlighting:
- 15 years of infrastructure engineering experience
- Unix/Linux systems administration (Solaris specialist)
- Cloud architecture (AWS, multi-cloud)
- Kubernetes and container orchestration (CKA certified)
- MLOps and AI infrastructure
- DevOps practices and automation
- Complete work history (2010-present)
- Education and certifications

**File**: [CV-Gonzalo-Acosta.md](cv/CV-Gonzalo-Acosta.md)

### LinkedIn Optimization ([linkedin/](linkedin/))

Comprehensive guide to improve LinkedIn profile presence:
- Profile headline templates
- About section optimization
- Experience descriptions
- Skills and endorsements strategy
- Content creation ideas
- Engagement tactics
- 30-day action plan
- Banner and visual optimization

**File**: [improvement-tips.md](linkedin/improvement-tips.md)

### Deployment Guides ([deployment/](deployment/))

Step-by-step instructions for deploying the portfolio:

#### GitHub Pages Setup
- Repository configuration
- GitHub Pages enablement
- Custom domain setup
- HTTPS enforcement
- GitHub Actions automation

**File**: [github-pages.md](deployment/github-pages.md)

Cloudflare (DNS, SSL/TLS, security headers) is managed as code — see [../terraform/README.md](../terraform/README.md).

## 🚀 Quick Links

### Main Documentation
- [📄 Main README](../README.md) - Repository overview
- [💼 Professional CV](cv/CV-Gonzalo-Acosta.md) - Resume and work history
- [🔗 LinkedIn Guide](linkedin/improvement-tips.md) - Profile optimization

### Technical Documentation
- [📦 Terraform Guide](../terraform/README.md) - Infrastructure as Code
- [🚀 GitHub Pages Deployment](deployment/github-pages.md) - Hosting setup

### External Resources
- [🌐 Live Site](https://gonzaloacosta.me) - Production website
- [💻 GitHub Repository](https://github.com/gonzaloacosta/me) - Source code
- [📧 Contact](mailto:contact@gonzaloacosta.me) - Get in touch

## 📝 Documentation Standards

All documentation in this project follows these standards:

### Markdown Style
- Use GitHub Flavored Markdown (GFM)
- Headers: `#` for h1, `##` for h2, etc.
- Code blocks: Use fenced code blocks with language syntax
- Lists: Use `-` for unordered, `1.` for ordered
- Links: Use descriptive link text

### Structure
- Start with a clear title (h1)
- Include table of contents for long docs (> 200 lines)
- Use sections logically (h2, h3, h4)
- Add code examples where relevant
- Include troubleshooting sections when applicable

### Content
- Write for technical audience (senior developer level)
- Be concise but complete
- Include real examples, not placeholders
- Add command examples with expected output
- Keep documentation up-to-date

### File Naming
- Use lowercase with hyphens: `deployment-guide.md`
- Be descriptive: `github-pages.md` not `gh.md`
- Avoid special characters and spaces

## 🔄 Updating Documentation

When making changes:

1. **Update affected documents**
   ```bash
   # Edit the relevant file
   nano docs/deployment/github-pages.md
   ```

2. **Keep structure consistent**
   - Match existing formatting
   - Update table of contents if present
   - Add dates to changelog sections

3. **Commit with clear messages**
   ```bash
   git add docs/
   git commit -m "docs: update Cloudflare SSL/TLS configuration steps"
   git push
   ```

4. **Update last modified date**
   - Add `*Last updated: YYYY-MM-DD*` at bottom of changed files

## 🐛 Found an Issue?

If you find any errors or outdated information:
- Open an issue on GitHub
- Submit a pull request with corrections
- Email: contact@gonzaloacosta.me

## 📖 Additional Resources

### Terraform Documentation
See [../terraform/README.md](../terraform/README.md) for:
- Cloudflare provider setup
- DNS configuration
- SSL/TLS automation
- Security rules
- Performance optimization

### LinkedIn Assets
See [../linkedin/](../linkedin/) for:
- Banner HTML templates (`assets/`)
- Post drafts (`post/`)

## 🎯 Documentation Roadmap

Future documentation planned:

- [ ] Analytics setup guide (Google Analytics, Plausible)
- [ ] SEO optimization guide
- [ ] Performance monitoring guide
- [ ] Backup and disaster recovery procedures
- [ ] Migration guide (for moving to different hosting)
- [ ] Customization guide (for others using this as template)

---

**Maintained by**: Gonzalo Acosta
**Last updated**: 2026-01-20
**Questions?** contact@gonzaloacosta.me
