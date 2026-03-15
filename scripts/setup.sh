#!/bin/bash

# Domot Development Setup Script
# This script sets up the development environment

set -e

echo "🚀 Setting up Domot development environment..."

# Check prerequisites
command -v node >/dev/null 2>&1 || { echo "❌ Node.js is required but not installed."; exit 1; }
command -v cargo >/dev/null 2>&1 || { echo "❌ Rust is required but not installed."; exit 1; }
command -v docker >/dev/null 2>&1 || { echo "⚠️  Docker not found. You may need to install PostgreSQL manually."; }

# Setup database
if command -v docker >/dev/null 2>&1; then
    echo "📦 Starting PostgreSQL container..."
    docker run -d \
        --name domot-db \
        -e POSTGRES_USER=domot \
        -e POSTGRES_PASSWORD=domot \
        -e POSTGRES_DB=domot \
        -p 5432:5432 \
        postgres:16 || echo "⚠️  Container already exists or failed to start"
    
    echo "✅ Database started"
else
    echo "⚠️  Please start PostgreSQL manually"
fi

# Setup backend
echo "⚙️  Setting up backend..."
cd apps/api
cp .env.example .env 2>/dev/null || true
cargo fetch
echo "✅ Backend ready"

# Setup frontend
echo "⚙️  Setting up frontend..."
cd ../web
cp .env.example .env.local 2>/dev/null || true
npm install
echo "✅ Frontend ready"

echo ""
echo "🎉 Setup complete!"
echo ""
echo "To start development:"
echo "  Backend:  cd apps/api && cargo run"
echo "  Frontend: cd apps/web && npm run dev"
echo ""
echo "Access the app at:"
echo "  - Frontend: http://localhost:3000"
echo "  - API: http://localhost:8080"
