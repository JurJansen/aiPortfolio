# Deployment Options

Your portfolio can be deployed to various platforms. Choose the one that suits you best!

## Option 1: NGINX (Recommended) 🚀

**Best for:** Full control, custom domains, optimal performance

Follow the steps in `QUICKSTART.md` or `README.md`

**Pros:**
- Full control over configuration
- Best performance
- Can use custom domain with SSL
- Free if you have a VPS

**Cons:**
- Requires server setup and maintenance
- Need to handle updates and security

---

## Option 2: GitHub Pages 📄

**Best for:** Free hosting, simple setup, no server needed

### Setup

1. Update `next.config.ts`:
   ```ts
   output: "export",
   images: {
     unoptimized: true,
   },
   // Add this:
   assetPrefix: process.env.NODE_ENV === 'production' ? '/your-repo-name' : '',
   ```

2. Build and move files:
   ```bash
   bun run build
   # Move out/ to docs/
   mv out docs
   ```

3. Enable GitHub Pages:
   - Go to Repository Settings → Pages
   - Source: Deploy from a branch
   - Branch: `main` → `/docs`

4. For custom domain, create a `CNAME` file in `out/`:
   ```
   your-domain.com
   ```

**Pros:**
- Completely free
- Easy setup
- HTTPS included
- Automatic deployment from Git

**Cons:**
- Limited configuration options
- Build process not included (needs manual or GitHub Actions)

---

## Option 3: Vercel ⚡

**Best for:** Next.js projects, automatic deployments, edge hosting

### Setup

1. Install Vercel CLI:
   ```bash
   bun install -g vercel
   ```

2. Deploy:
   ```bash
   vercel
   ```

3. Or connect your GitHub repository to vercel.com

**Pros:**
- Optimized for Next.js
- Automatic deployments from Git
- Edge network for global performance
- Free tier available
- HTTPS included

**Cons:**
- Vendor lock-in
- Less control over server config

---

## Option 4: Netlify 🌐

**Best for:** Static sites, form handling, easy setup

### Setup

1. Connect your GitHub repository to Netlify

2. Configure build settings:
   - Build command: `bun run build`
   - Publish directory: `out`
   - Node version: 18 or higher

3. Deploy!

**Pros:**
- Very easy setup
- Automatic deployments
- Free tier available
- Built-in form handling
- HTTPS included

**Cons:**
- Vendor lock-in
- Less control than NGINX

---

## Option 5: Cloudflare Pages ☁️

**Best for:** Global CDN, DDoS protection, free SSL

### Setup

1. Connect your GitHub repository

2. Configure:
   - Build command: `bun run build`
   - Build output directory: `out`

3. Deploy!

**Pros:**
- Global CDN
- DDoS protection
- Free tier available
- Fast performance

**Cons:**
- Vendor lock-in
- Newer platform

---

## Comparison Table

| Platform       | Cost   | Performance | Setup Difficulty | Custom Domain | SSL |
|----------------|--------|-------------|------------------|---------------|-----|
| NGINX          | $*     | ⭐⭐⭐⭐⭐    | Medium          | ✅            | ✅  |
| GitHub Pages   | Free   | ⭐⭐⭐      | Easy            | ✅            | ✅  |
| Vercel         | Free*  | ⭐⭐⭐⭐⭐    | Easy            | ✅            | ✅  |
| Netlify        | Free*  | ⭐⭐⭐⭐     | Easy            | ✅            | ✅  |
| Cloudflare     | Free*  | ⭐⭐⭐⭐⭐    | Easy            | ✅            | ✅  |

*Requires server hosting for NGINX
*Free tier available with limits

---

## Recommendation

### For Beginners
👉 **Vercel** or **Netlify** - Easy setup, free, great performance

### For Personal Projects
👉 **GitHub Pages** - Free, simple, integrates with your code

### For Production/Professional
👉 **NGINX** - Full control, best performance, cost-effective with VPS

### For Maximum Speed
👉 **Vercel** or **Cloudflare Pages** - Edge network for global performance

---

## Quick Decision Guide

**Choose NGINX if:**
- You have a VPS/server
- Want full control
- Need custom configuration
- Prefer self-hosting

**Choose Vercel if:**
- Building with Next.js
- Want automatic deployments
- Need edge performance
- Like easy setup

**Choose GitHub Pages if:**
- Want something free
- Already using GitHub
- Don't mind manual builds
- Simple static site is fine

Choose Netlify if:
- Want easy setup
- Need form handling
- Like drag-and-drop
- Want automatic deployments

Choose Cloudflare Pages if:
- Want global CDN
- Need DDoS protection
- Want fast performance
- Like Cloudflare ecosystem

---

## Domain & SSL

All platforms support:
- ✅ Custom domains
- ✅ HTTPS/SSL certificates
- ✅ Automatic SSL renewal

For NGINX, use Certbot:
```bash
sudo apt install certbot python3-certbot-nginx
sudo certbot --nginx -d your-domain.com
```

---

Need more help? Check the README.md for detailed setup instructions!
