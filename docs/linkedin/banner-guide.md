# 🎨 LinkedIn Banner Guide

## Your Custom Banner

I've created a professional LinkedIn banner highlighting your **Unix**, **Security**, and **Cloud** skills with TokyoNight colors.

### Files Created

1. **linkedin-banner.html** - Interactive HTML version (best for screenshots)
2. **linkedin-banner.svg** - Pure SVG version (for conversion tools)

---

## 📐 Banner Specifications

- **Dimensions**: 1584 x 396 pixels (LinkedIn recommended size)
- **Format**: PNG (after conversion)
- **Color Scheme**: TokyoNight (matches your portfolio)
- **Design**: Clean, professional, tech-focused

---

## 🎯 Banner Features

### Visual Elements
- **Gradient background** with subtle grid pattern
- **Your name** in large, bold text
- **Terminal prompt** for authentic tech aesthetic
- **Three skill badges**:
  - ☀️ **UNIX** (Solaris • Linux • Systems) - Golden/Yellow accent
  - 🔒 **SECURITY** (DevSecOps • Compliance) - Red accent
  - ☁️ **CLOUD** (AWS • K8s • Infrastructure) - Cyan accent
- **Status indicators**: Barcelona location, 10+ years experience
- **Pulsing dot animation** for "online/active" feel

---

## 📥 Method 1: Screenshot (Easiest)

### Step 1: Open the Banner
```bash
cd ~/github/gonzaloacosta/cv-landing-page
open linkedin-banner.html
```

### Step 2: Take Screenshot

**macOS:**
1. Press `Cmd + Shift + 4`
2. Press `Space` (cursor becomes a camera)
3. Click on the banner area
4. Screenshot saved to Desktop

**Windows:**
1. Use Snipping Tool or `Win + Shift + S`
2. Select the banner area
3. Save the screenshot

**Linux:**
```bash
gnome-screenshot -a
# or
flameshot gui
```

### Step 3: Upload to LinkedIn
1. Go to your LinkedIn profile
2. Click the **camera icon** on your banner (top right of banner area)
3. Click **Change photo** → **Upload photo**
4. Select your screenshot
5. Adjust position if needed
6. Click **Apply**

---

## 📥 Method 2: Convert SVG to PNG (Better Quality)

### Option A: Using Online Converter (Easiest)

1. Go to https://cloudconvert.com/svg-to-png
2. Upload `linkedin-banner.svg`
3. Set width to **1584** pixels
4. Convert and download
5. Upload to LinkedIn

### Option B: Using Inkscape (Best Quality)

```bash
# Install Inkscape
# macOS:
brew install --cask inkscape

# Ubuntu/Debian:
sudo apt install inkscape

# Convert SVG to PNG
inkscape linkedin-banner.svg \
  --export-type=png \
  --export-filename=linkedin-banner.png \
  --export-width=1584 \
  --export-height=396
```

### Option C: Using ImageMagick

```bash
# Install ImageMagick
brew install imagemagick  # macOS
sudo apt install imagemagick  # Linux

# Convert
convert -density 300 linkedin-banner.svg \
  -resize 1584x396 \
  -quality 100 \
  linkedin-banner.png
```

### Option D: Using Browser (Chrome/Firefox)

1. Open `linkedin-banner.svg` in browser
2. Right-click → "Save As..."
3. Some browsers may save as PNG directly
4. Or take a screenshot at 100% zoom

---

## 🎨 Customization (If Needed)

Want to change colors, text, or layout? Edit the files:

### Change Name/Title
**In `linkedin-banner.html`** (around line 150):
```html
<h1>GONZALO ACOSTA</h1>
<p class="tagline">DevOps Engineer • Cloud Architect • MLOps Specialist</p>
```

**In `linkedin-banner.svg`** (around line 34):
```xml
<text x="80" y="95">GONZALO ACOSTA</text>
<text x="80" y="125">DevOps Engineer • Cloud Architect • MLOps Specialist</text>
```

### Change Skills
Edit the three skill badges to highlight different technologies:

**HTML version** (around line 180-220):
```html
<div class="skill-badge unix">
    <div class="icon">☀️</div>
    <div class="title">UNIX</div>
    <div class="subtitle">Solaris • Linux • Systems</div>
</div>
```

**SVG version** (around line 45-70):
```xml
<text x="90" y="40">☀️</text>
<text x="90" y="70">UNIX</text>
<text x="90" y="90">Solaris • Linux • Systems</text>
```

### Change Colors

Edit these CSS variables in `linkedin-banner.html`:
```css
/* TokyoNight colors - change to your preference */
--bg-dark: #1a1b26;
--fg: #c0caf5;
--blue: #7aa2f7;
--cyan: #7dcfff;
--yellow: #e0af68;
--red: #f7768e;
--purple: #bb9af7;
```

---

## ✅ Quality Checklist

Before uploading to LinkedIn:

- [ ] Banner is **1584 x 396** pixels
- [ ] Text is readable at thumbnail size
- [ ] Colors look good (not too dark/bright)
- [ ] Your name is prominent
- [ ] Skills are clearly visible
- [ ] No pixelation or blur
- [ ] File size < 8MB (LinkedIn limit)

---

## 🎯 LinkedIn Banner Best Practices

### Do's ✅
- Keep text large and readable
- Use high contrast for readability
- Highlight 2-4 key skills/achievements
- Keep it professional but show personality
- Test how it looks on mobile

### Don'ts ❌
- Don't overcrowd with text
- Don't use low-resolution images
- Don't include contact info (use profile sections)
- Don't use copyrighted images
- Don't make it too "busy"

---

## 📱 Preview How It Looks

### Desktop View
- Your banner will show above your profile photo
- Text should be clearly readable
- Skills should stand out

### Mobile View
- Banner may be cropped/zoomed
- Keep important elements in the center
- Test on your phone after uploading

---

## 🔄 Updating Your Banner

When you want to update:

1. Edit `linkedin-banner.html` or `linkedin-banner.svg`
2. Convert to PNG using methods above
3. Upload to LinkedIn (same process)
4. LinkedIn keeps version history (can revert if needed)

---

## 🎨 Alternative Design Ideas

Want something different? Consider:

### Tech Terminal Style
- More command-line elements
- Matrix-style code rain
- Terminal windows

### Minimal Professional
- Just name + title
- Solid color gradient
- Very clean and corporate

### Skill Showcase
- More skill badges (5-6)
- Project highlights
- Certification logos

### Personal Brand
- Add your photo
- Include a tagline/motto
- Show your personality more

Let me know if you want me to create alternative versions!

---

## 🆘 Troubleshooting

### Banner looks blurry on LinkedIn
- Ensure PNG is exactly 1584 x 396 pixels
- Export at high DPI (300 or higher)
- Don't resize after conversion

### Colors look different on LinkedIn
- LinkedIn compresses images
- Export as PNG with sRGB color profile
- Test with slightly higher contrast

### Text is hard to read
- Increase font sizes
- Use more contrast
- Simplify background

### File size too large
- Compress PNG (use tinypng.com)
- Reduce color depth
- LinkedIn limit is 8MB (you'll be way under)

---

## 📊 Banner Metrics (After Upload)

Track how your banner performs:

- **Profile views**: Good banner = more clicks
- **Connection requests**: Professional look helps
- **Message rate**: Clear positioning attracts right people

Update your banner every 6-12 months to keep fresh!

---

## 🚀 Quick Start

**Fastest method (3 minutes):**

```bash
# 1. Open the banner
cd ~/github/gonzaloacosta/cv-landing-page
open linkedin-banner.html

# 2. Screenshot it (Cmd+Shift+4, Space, Click)

# 3. Go to LinkedIn and upload!
```

That's it! 🎉

---

## 📚 Resources

- [LinkedIn Image Specifications](https://www.linkedin.com/help/linkedin/answer/a519284)
- [Free PNG Compression](https://tinypng.com/)
- [SVG to PNG Converter](https://cloudconvert.com/svg-to-png)
- [Inkscape Download](https://inkscape.org/release/)

---

**Questions or want design changes?** Just ask! 🎨
