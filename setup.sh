#!/bin/bash

# Local Development Setup Script
# This script sets up everything needed for local development

set -e

echo "🚀 Employee Management Portal - Local Setup"
echo "==========================================="

# Check for required tools
echo "Checking required tools..."

if ! command -v docker &> /dev/null; then
    echo "❌ Docker is not installed"
    exit 1
fi

if ! command -v docker-compose &> /dev/null; then
    echo "❌ Docker Compose is not installed"
    exit 1
fi

if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed"
    exit 1
fi

echo "✅ All tools are available"

# Install dependencies
echo ""
echo "Installing backend dependencies..."
cd my-app
npm install
cd ..

echo "Installing frontend dependencies..."
cd my-app/client
npm install
cd ../..

echo "✅ Dependencies installed"

# Start services with Docker Compose
echo ""
echo "Starting services with Docker Compose..."
docker-compose up -d

echo ""
echo "========================================="
echo "✅ Setup completed successfully!"
echo "========================================="
echo ""
echo "📊 Services Status:"
docker-compose ps
echo ""
echo "🌐 Access the application:"
echo "Frontend: http://localhost:3001"
echo "Backend: http://localhost:3000"
echo ""
echo "📝 Default Credentials:"
echo "Email: demo@example.com"
echo "Password: (any password)"
echo ""
echo "Use 'make help' for more commands"
echo "Use 'docker-compose logs -f' to view logs"
