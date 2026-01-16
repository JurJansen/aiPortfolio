# Modern Portfolio Website

A beautiful, modern portfolio website built with Next.js 15, TypeScript, and Tailwind CSS, ready to be deployed to NGINX.

## Features

- 🎨 Modern, clean design with smooth animations
- 📱 Fully responsive (mobile-first approach)
- 🌙 Light/Dark mode support
- ⚡ Static site export for fast deployment
- 🎯 Sections: Hero, About, Skills, Projects, Contact
- 🔗 Social links and navigation
- ✨ Beautiful gradient backgrounds and hover effects

## Tech Stack

- **Framework**: Next.js 15 with App Router
- **Language**: TypeScript 5
- **Styling**: Tailwind CSS 4 with shadcn/ui components
- **Icons**: Lucide React

## Quick Start

### Installation

```bash
# Install dependencies
bun install

# Run development server
bun run dev
```

Open [http://localhost:3000](http://localhost:3000) to view your portfolio.

## Deployment to NGINX

### Step 1: Build the Static Site

```bash
# Build the project for static export
bun run build
```

This will create an `out` directory with all the static HTML, CSS, and JavaScript files.

### Step 2: Upload to Your Server

You can upload the contents of the `out` directory to your NGINX server using:

- **SCP** (Secure Copy)
  ```bash
  scp -r out/* user@your-server:/var/www/portfolio/
  ```

- **Git** (recommended)
  ```bash
  # Initialize git
  git init
  git add .
  git commit -m "Initial portfolio"

  # Push to GitHub
  git remote add origin https://github.com/yourusername/your-repo.git
  git branch -M main
  git push -u origin main

  # Then clone on your server
  git clone https://github.com/yourusername/your-repo.git /var/www/portfolio
  cd /var/www/portfolio
  bun run build
  ```

### Step 3: Configure NGINX

Create a new NGINX configuration file:

```nginx
server {
    listen 80;
    server_name your-domain.com www.your-domain.com;

    root /var/www/portfolio/out;
    index.html;

    # Handle client-side routing
    location / {
        try_files $uri $uri/ /index.html;
    }

    # Cache static assets
    location ~* \.(js|css|png|jpg|jpeg|gif|ico|svg|woff|woff2|ttf|eot)$ {
        expires 1y;
        add_header Cache-Control "public, immutable";
    }

    # Gzip compression
    gzip on;
    gzip_vary on;
    gzip_min_length 1024;
    gzip_types text/plain text/css text/xml text/javascript application/x-javascript application/xml+rss application/javascript;
}
```

Place this configuration in `/etc/nginx/sites-available/portfolio`, then:

```bash
# Create symbolic link
sudo ln -s /etc/nginx/sites-available/portfolio /etc/nginx/sites-enabled/

# Test NGINX configuration
sudo nginx -t

# Restart NGINX
sudo systemctl restart nginx
```

### Step 4: HTTPS (Optional but Recommended)

Use Certbot for free SSL certificates:

```bash
sudo apt install certbot python3-certbot-nginx
sudo certbot --nginx -d your-domain.com -d www.your-domain.com
```

## Customization

### Personal Information

Edit the following sections in `src/app/page.tsx`:

1. **Name**: Replace "Your Name" with your actual name
2. **Social Links**: Update the href attributes with your actual social media URLs
3. **Projects**: Replace the placeholder projects with your real projects
4. **Skills**: Update the skills list with your actual skills and proficiency levels
5. **Contact Info**: Update email addresses and other contact information

### Styling

The portfolio uses Tailwind CSS for styling. You can customize colors and themes by editing:

- `src/app/globals.css` - Global styles and color variables
- `src/app/layout.tsx` - Fonts and metadata

### Adding Sections

To add a new section:

1. Create a new section with a unique id in `src/app/page.tsx`
2. Add it to the navigation links array
3. Add appropriate content and styling

## Project Structure

```
my-project/
├── src/
│   ├── app/
│   │   ├── globals.css       # Global styles
│   │   ├── layout.tsx        # Root layout with metadata
│   │   └── page.tsx          # Main portfolio page
│   ├── components/
│   │   └── ui/               # shadcn/ui components
│   ├── hooks/
│   │   └── use-toast.ts      # Toast hook
│   └── lib/
│       ├── db.ts             # Database utilities (not used in static export)
│       └── utils.ts          # Utility functions
├── public/                   # Static assets
├── next.config.ts            # Next.js configuration (static export)
└── package.json              # Dependencies
```

## Building for Production

```bash
# Run linting
bun run lint

# Build static files
bun run build

# Output will be in the 'out' directory
```

## Troubleshooting

### Build Errors

If you encounter build errors:

1. Clear the Next.js cache:
   ```bash
   rm -rf .next
   ```

2. Reinstall dependencies:
   ```bash
   rm -rf node_modules
   bun install
   ```

3. Try building again:
   ```bash
   bun run build
   ```

### NGINX 404 Errors

If you get 404 errors on NGINX:

1. Ensure the `out` directory exists and contains `index.html`
2. Check that NGINX root path points to the correct directory
3. Verify file permissions: `chmod -R 755 /var/www/portfolio`

### Routes Not Working

Client-side routing works through `try_files $uri $uri/ /index.html` in NGINX config. If routes don't work, verify this directive is present.

## Performance Optimization

The portfolio is optimized for performance:

- Static HTML generation
- Image optimization disabled for static export (set `unoptimized: true`)
- CSS inlining for faster loading
- Minimal JavaScript bundle
- Gzip compression recommended on NGINX

## License

This portfolio is free to use and modify for your personal projects.

## Support

For issues or questions:

1. Check this README for troubleshooting
2. Review Next.js documentation: https://nextjs.org/docs
3. Review Tailwind CSS documentation: https://tailwindcss.com/docs

---

Built with ❤️ using Next.js and Tailwind CSS
