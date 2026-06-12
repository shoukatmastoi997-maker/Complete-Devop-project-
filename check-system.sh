#!/bin/bash

# Installation and setup verification script
# Checks all prerequisites and helps troubleshoot

echo "🔍 Employee Management Portal - Installation Check"
echo "=================================================="
echo ""

# Check Docker
echo -n "Checking Docker... "
if command -v docker &> /dev/null; then
    DOCKER_VERSION=$(docker --version | cut -d' ' -f3 | cut -d',' -f1)
    echo "✅ $DOCKER_VERSION"
else
    echo "❌ NOT INSTALLED"
    echo "   Install from: https://docker.com/products/docker-desktop"
fi

# Check Docker Compose
echo -n "Checking Docker Compose... "
if command -v docker-compose &> /dev/null; then
    COMPOSE_VERSION=$(docker-compose --version | cut -d' ' -f3 | cut -d',' -f1)
    echo "✅ $COMPOSE_VERSION"
else
    echo "❌ NOT INSTALLED"
    echo "   Install from: https://docs.docker.com/compose/install/"
fi

# Check Node.js
echo -n "Checking Node.js... "
if command -v node &> /dev/null; then
    NODE_VERSION=$(node --version)
    echo "✅ $NODE_VERSION"
else
    echo "❌ NOT INSTALLED"
    echo "   Install from: https://nodejs.org"
fi

# Check kubectl (optional)
echo -n "Checking kubectl... "
if command -v kubectl &> /dev/null; then
    KUBECTL_VERSION=$(kubectl version --client --short 2>/dev/null | grep -o 'v[0-9.]*')
    echo "✅ $KUBECTL_VERSION (Kubernetes deployment ready)"
else
    echo "⚠️  NOT INSTALLED (optional, needed for Kubernetes only)"
fi

# Check Docker daemon
echo ""
echo -n "Checking Docker daemon... "
if docker ps &> /dev/null; then
    echo "✅ Running"
else
    echo "❌ NOT RUNNING"
    echo "   Start Docker Desktop or Docker daemon"
fi

# Check disk space
echo ""
echo -n "Checking available disk space... "
AVAILABLE=$(df . | tail -1 | awk '{print $4}')
AVAILABLE_GB=$((AVAILABLE / 1024 / 1024))
if [ $AVAILABLE_GB -gt 5 ]; then
    echo "✅ ${AVAILABLE_GB}GB available"
else
    echo "⚠️  ${AVAILABLE_GB}GB available (recommended 5GB+)"
fi

# Summary
echo ""
echo "=================================================="
echo "Summary:"
echo "- Docker: $(command -v docker &> /dev/null && echo '✅' || echo '❌')"
echo "- Docker Compose: $(command -v docker-compose &> /dev/null && echo '✅' || echo '❌')"
echo "- Node.js: $(command -v node &> /dev/null && echo '✅' || echo '❌')"
echo "- kubectl: $(command -v kubectl &> /dev/null && echo '✅' || echo '⚠️')"
echo ""

if command -v docker &> /dev/null && command -v docker-compose &> /dev/null; then
    echo "✅ You're ready to run the application locally!"
    echo "   Run: docker-compose up -d"
    echo "   Then access: http://localhost:3001"
else
    echo "❌ Please install required tools above"
fi
