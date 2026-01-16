# Portfolio Website - Complete Package

A modern, beautiful portfolio website ready for deployment to NGINX or any hosting platform.

## ✨ What's Included

### 🎨 The Portfolio Website
A complete, modern portfolio with:
- **Hero Section**: Eye-catching introduction with name and tagline
- **About Section**: Personal information and what you do
- **Skills Section**: Showcase your technical skills with progress bars
- **Projects Section**: Display your work with beautiful cards
- **Contact Section**: Contact form and social links
- **Navigation**: Smooth scrolling navigation with active state
- **Responsive Design**: Mobile-first, works on all devices
- **Animations**: Smooth transitions and hover effects
- **Dark Mode**: Automatic theme support
- **Sticky Footer**: Always stays at the bottom

### 📁 Project Files

#### Core Files
- `src/app/page.tsx` - Main portfolio page (everything is here!)
- `src/app/layout.tsx` - Root layout with metadata
- `src/app/globals.css` - Global styles and theme
- `next.config.ts` - Configured for static export

#### Documentation
- `README.md` - Complete deployment guide for NGINX
- `QUICKSTART.md` - Quick start instructions for customization
- `DEPLOYMENT_OPTIONS.md` - Alternative hosting platforms (Vercel, Netlify, etc.)
- `.github/DEPLOYMENT.md` - GitHub Actions setup guide

#### Deployment Tools
- `nginx.conf.example` - NGINX configuration template
- `deploy.sh` - Automated deployment script
- `.github/workflows/deploy.yml` - GitHub Actions workflow
- `.gitignore` - Git ignore file

## 🚀 Quick Start

### 1. Customize Your Portfolio

Edit `src/app/page.tsx`:

```typescript
// Change your name
<h1>Hi, I'm Your Name</h1>

// Update social links
<a href="https://github.com/yourusername">...</a>

// Add your projects
const projects = [
  {
    title: 'Your Project',
    description: 'Project description...',
    tags: ['Next.js', 'TypeScript'],
    link: 'https://demo.com',
    github: 'https://github.com/repo',
  }
]

// Update your skills
const skills = [
  { name: 'React', level: 95, icon: Code },
]
```

### 2. Test Locally

```bash
# Install dependencies
bun install

# Start development server
bun run dev
```

Open http://localhost:3000

### 3. Build for Production

```bash
# Build static files
bun run build
```

This creates an `out/` directory with all your files.

### 4. Deploy to NGINX

```bash
# Upload to server
scp -r out/* user@your-server:/var/www/portfolio/

# Or use the deploy script
./deploy.sh
```

Then configure NGINX using `nginx.conf.example`.

## 🎯 Features

### Design
- ✅ Modern, clean aesthetic
- ✅ Beautiful gradient backgrounds
- ✅ Smooth animations
- ✅ Hover effects
- ✅ Card-based layouts
- ✅ Badge components for tags
- ✅ Consistent spacing and padding

### Functionality
- ✅ Smooth scroll navigation
- ✅ Active section highlighting
- ✅ Mobile responsive menu
- ✅ Contact form (UI ready)
- ✅ Social media links
- ✅ Project cards with links
- ✅ Skills with progress bars

### Technical
- ✅ Static site generation (no server needed)
- ✅ Optimized for performance
- ✅ TypeScript for type safety
- ✅ Tailwind CSS for styling
- ✅ shadcn/ui components
- ✅ SEO optimized metadata

## 📦 Deployment Options

Choose your preferred hosting platform:

1. **NGINX** (Recommended) - Full control, best performance
   - See `README.md` for detailed instructions

2. **Vercel** - Optimized for Next.js, automatic deployments
   - See `DEPLOYMENT_OPTIONS.md`

3. **Netlify** - Easy setup, form handling
   - See `DEPLOYMENT_OPTIONS.md`

4. **GitHub Pages** - Completely free
   - See `DEPLOYMENT_OPTIONS.md`

5. **Cloudflare Pages** - Global CDN
   - See `DEPLOYMENT_OPTIONS.md`

## 🔧 Customization Guide

### Change Colors
Edit `src/app/globals.css`:

```css
:root {
  --primary: oklch(0.205 0 0);  /* Main color */
  --accent: oklch(0.97 0 0);    /* Accent color */
  /* ... more colors */
}
```

### Add New Section
1. Add section in `src/app/page.tsx`:
   ```tsx
   <section id="new-section" className="py-24">
     <div className="max-w-6xl mx-auto px-4">
       {/* Your content */}
     </div>
   </section>
   ```

2. Add to navigation:
   ```tsx
   { name: 'New Section', id: 'new-section' }
   ```

### Update Metadata
Edit `src/app/layout.tsx`:
```tsx
export const metadata: Metadata = {
  title: "Your Name | Portfolio",
  description: "Your description...",
}
```

## 📱 Responsive Breakpoints

- Mobile: < 640px
- Tablet: 640px - 1024px
- Desktop: > 1024px

All sections are fully responsive!

## 🎨 Design Tokens

The portfolio uses CSS custom properties for consistent theming:
- Colors: `--primary`, `--secondary`, `--accent`, etc.
- Radius: `--radius`
- Fonts: `--font-geist-sans`, `--font-geist-mono`

## 🚨 Important Notes

### Static Export
The project is configured for static export (`output: "export"`). This means:
- ✅ No server needed
- ✅ Can be hosted anywhere
- ✅ Fast performance
- ⚠️ Images must be unoptimized (already configured)
- ⚠️ No server-side features (API routes, etc.)

### Client-Side Only
All code runs on the client-side (`'use client'`), perfect for static sites.

## 📝 File Structure

```
my-project/
├── src/
│   ├── app/
│   │   ├── page.tsx          # Main portfolio (EDIT THIS!)
│   │   ├── layout.tsx        # Root layout
│   │   └── globals.css       # Global styles
│   ├── components/ui/        # shadcn/ui components
│   └── lib/                  # Utilities
├── public/                   # Static assets
├── out/                      # Build output (created after build)
├── .github/
│   ├── workflows/
│   │   └── deploy.yml        # GitHub Actions
│   └── DEPLOYMENT.md         # Deployment guide
├── next.config.ts            # Next.js config
├── tailwind.config.ts        # Tailwind config
├── README.md                 # Main documentation
├── QUICKSTART.md             # Quick start guide
├── DEPLOYMENT_OPTIONS.md     # Hosting options
├── nginx.conf.example        # NGINX config
└── deploy.sh                 # Deployment script
```

## 🎯 Next Steps

1. **Customize**: Edit `src/app/page.tsx` with your information
2. **Test**: Run `bun run dev` and preview in browser
3. **Build**: Run `bun run build` to create static files
4. **Deploy**: Upload `out/` to your hosting platform
5. **Enjoy**: Share your beautiful portfolio with the world!

## 💡 Tips

- Start by changing "Your Name" in the hero section
- Replace placeholder links with your actual URLs
- Add real projects you've worked on
- Update skills to match your expertise
- Customize colors to match your brand
- Test on mobile devices for responsiveness
- Run `bun run lint` before committing

## 🆘 Support

For issues or questions:
1. Check `README.md` for NGINX deployment
2. Check `QUICKSTART.md` for quick guidance
3. Check `DEPLOYMENT_OPTIONS.md` for alternative hosting
4. Review the code comments in `src/app/page.tsx`

## 📄 License

This portfolio is free to use and modify for your personal projects.

---

**Built with ❤️ using Next.js 15, TypeScript, and Tailwind CSS**

Ready to deploy? Start with `QUICKSTART.md`!
