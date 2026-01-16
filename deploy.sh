#!/bin/bash

# Portfolio Deployment Script
# This script builds the portfolio and prepares it for deployment

echo "🚀 Starting Portfolio Deployment..."

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check if bun is installed
if ! command -v bun &> /dev/null; then
    echo -e "${YELLOW}⚠️  Bun is not installed. Please install bun first:${NC}"
    echo "curl -fsSL https://bun.sh/install | bash"
    exit 1
fi

# Install dependencies if node_modules doesn't exist
if [ ! -d "node_modules" ]; then
    echo "📦 Installing dependencies..."
    bun install
fi

# Run linting
echo "🔍 Running linting..."
bun run lint
if [ $? -ne 0 ]; then
    echo -e "${YELLOW}⚠️  Linting found issues. Fix them before deploying.${NC}"
    exit 1
fi

# Build the project
echo "🔨 Building the portfolio..."
bun run build

if [ $? -ne 0 ]; then
    echo -e "${YELLOW}❌ Build failed. Please check the errors above.${NC}"
    exit 1
fi

echo -e "${GREEN}✅ Build successful!${NC}"
echo ""
echo "📁 Static files are ready in the 'out' directory"
echo ""
echo "Next steps:"
echo "1. Upload the contents of 'out' to your server"
echo "2. Configure NGINX (see nginx.conf.example)"
echo "3. Restart NGINX: sudo systemctl restart nginx"
echo ""
echo "Example deployment command:"
echo "scp -r out/* user@your-server:/var/www/portfolio/"
