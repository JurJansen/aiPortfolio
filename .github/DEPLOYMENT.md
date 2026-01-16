# GitHub Actions Deployment

This portfolio includes a GitHub Actions workflow that can automatically deploy your site to your NGINX server when you push to the `main` branch.

## Setup Instructions

### 1. Configure Repository Secrets

Go to your GitHub repository: `Settings` → `Secrets and variables` → `Actions` → `New repository secret`

Add the following secrets:

#### SSH_PRIVATE_KEY
- Your SSH private key for connecting to your server
- Generate one if you don't have it:
  ```bash
  ssh-keygen -t rsa -b 4096 -C "github-actions"
  ```
- Copy the private key (usually at `~/.ssh/id_rsa`)
- Add the public key to your server's `~/.ssh/authorized_keys`

#### REMOTE_HOST
- Your server's IP address or domain
- Example: `192.168.1.100` or `your-domain.com`

#### REMOTE_USER
- Your SSH username on the server
- Example: `ubuntu`, `root`, or your username

### 2. Prepare Your Server

#### Create deployment directory
```bash
sudo mkdir -p /var/www/portfolio
sudo chown $USER:$USER /var/www/portfolio
```

#### Configure NGINX
Use the `nginx.conf.example` file to set up your NGINX configuration.

#### Test SSH connection
```bash
ssh $REMOTE_USER@$REMOTE_HOST
```

### 3. Enable GitHub Actions

1. Push your code to GitHub
2. Go to the `Actions` tab
3. Select the `Deploy Portfolio` workflow
4. Click `Run workflow` to manually trigger it, or just push to `main` branch

## Workflow Details

The workflow will:

1. ✅ Checkout your code
2. ✅ Setup Bun runtime
3. ✅ Install dependencies
4. ✅ Run linting checks
5. ✅ Build the portfolio (static export)
6. ✅ Deploy the `out/` directory to your server
7. ✅ Restart NGINX

## Manual Deployment

If you prefer not to use GitHub Actions, you can deploy manually:

```bash
# Build locally
bun run build

# Upload to server
scp -r out/* $REMOTE_USER@$REMOTE_HOST:/var/www/portfolio/

# Restart NGINX on server
ssh $REMOTE_USER@$REMOTE_HOST "sudo systemctl restart nginx"
```

## Troubleshooting

### Permission Denied
- Make sure SSH keys are properly configured
- Verify the user has write permissions to `/var/www/portfolio`

### Build Fails
- Check that all dependencies are in `package.json`
- Review the Actions logs for specific errors

### Deployment Fails
- Verify all secrets are correctly set
- Test SSH connection manually
- Check server disk space

### NGINX Won't Restart
- Test NGINX configuration: `sudo nginx -t`
- Check logs: `sudo journalctl -u nginx`

## Security Tips

- 🔐 Use SSH keys, not passwords
- 🔒 Limit SSH access by IP if possible
- 📝 Regularly rotate SSH keys
- 👤 Use a dedicated deployment user with limited permissions
- 🔑 Never commit secrets to your repository

## Alternative Deployment Options

### Netlify
1. Connect your GitHub repository to Netlify
2. Set build command: `bun run build`
3. Set publish directory: `out`

### Vercel
1. Import your repository to Vercel
2. Vercel will detect Next.js automatically
3. Deploy!

### GitHub Pages
1. Change output directory in next.config.ts to `docs`
2. Enable GitHub Pages in repository settings
3. Set source to `/docs` branch

---

Choose the deployment method that works best for you!
