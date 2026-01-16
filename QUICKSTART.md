# Quick Start Guide

## 1. Customize Your Portfolio 🎨

Edit `src/app/page.tsx` to personalize your portfolio:

### Change Your Name
```tsx
<h1 className="text-5xl sm:text-6xl lg:text-7xl font-bold tracking-tight">
  Hi, I'm{' '}
  <span className="bg-gradient-to-r from-primary via-purple-600 to-pink-600 bg-clip-text text-transparent">
    Your Name  {/* Change this to your name */}
  </span>
</h1>
```

### Update Social Links
Find and replace the placeholder `#` with your actual URLs:

```tsx
<a href="https://github.com/yourusername">...</a>
<a href="https://linkedin.com/in/yourprofile">...</a>
<a href="https://twitter.com/yourhandle">...</a>
<a href="mailto:your@email.com">...</a>
```

### Add Your Projects
Update the `projects` array with your real projects:

```tsx
{
  title: 'Your Project Name',
  description: 'Description of what the project does...',
  tags: ['Next.js', 'TypeScript', 'MongoDB'],
  link: 'https://your-project-demo.com',
  github: 'https://github.com/yourusername/project',
  image: 'linear-gradient(135deg, #667eea 0%, #764ba2 100%)',
}
```

### Update Skills
Modify the `skills` array with your actual skills:

```tsx
{
  name: 'Your Skill',
  level: 90,  // 0-100 proficiency
  icon: Code, // Choose from: Code, Palette, Database, Smartphone
}
```

## 2. Test Locally 🧪

```bash
# Install dependencies
bun install

# Start development server
bun run dev
```

Open http://localhost:3000 in your browser

## 3. Build for Production 📦

```bash
# Build the static site
bun run build
```

This creates an `out` directory with all your files.

## 4. Deploy to NGINX 🚀

### Option A: Manual Upload

```bash
# Upload to your server
scp -r out/* user@your-server:/var/www/portfolio/
```

### Option B: Use Git

```bash
# Initialize git repository
git init
git add .
git commit -m "Initial portfolio"

# Add GitHub remote
git remote add origin https://github.com/yourusername/portfolio.git
git push -u origin main

# On your server
git clone https://github.com/yourusername/portfolio.git /var/www/portfolio
cd /var/www/portfolio
bun install
bun run build
```

## 5. Configure NGINX ⚙️

1. Copy `nginx.conf.example` to `/etc/nginx/sites-available/portfolio`

2. Update the domain name and path

3. Create symlink:
   ```bash
   sudo ln -s /etc/nginx/sites-available/portfolio /etc/nginx/sites-enabled/
   ```

4. Test and restart:
   ```bash
   sudo nginx -t
   sudo systemctl restart nginx
   ```

## 6. Add HTTPS (Optional) 🔒

```bash
sudo apt install certbot python3-certbot-nginx
sudo certbot --nginx -d your-domain.com -d www.your-domain.com
```

## Customization Tips 💡

### Change Colors
Edit the color variables in `src/app/globals.css`:

```css
:root {
  --primary: oklch(0.205 0 0);  /* Change primary color */
  --accent: oklch(0.97 0 0);    /* Change accent color */
  /* etc. */
}
```

### Add Sections
1. Add a new section in `src/app/page.tsx`:
   ```tsx
   <section id="new-section" className="py-24">
     {/* Your content */}
   </section>
   ```

2. Add to navigation:
   ```tsx
   { name: 'New Section', id: 'new-section' }
   ```

### Update Metadata
Edit `src/app/layout.tsx` to change the page title and description:

```tsx
export const metadata: Metadata = {
  title: "Your Name | Portfolio",
  description: "Your custom description...",
}
```

## Common Issues 🔧

### Build fails
```bash
# Clean and rebuild
rm -rf .next node_modules
bun install
bun run build
```

### Images not loading
For static export, use `unoptimized: true` in `next.config.ts` (already configured)

### NGINX 404 errors
Make sure `try_files $uri $uri/ /index.html;` is in your NGINX config

---

Need help? Check the full README.md for detailed documentation.
