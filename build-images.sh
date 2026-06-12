#!/bin/bash

# Build and push Docker images to Docker Hub
# Usage: ./build-images.sh <docker-username> [version]

set -e

if [ -z "$1" ]; then
    echo "Usage: $0 <docker-username> [version]"
    echo "Example: $0 myusername v1.0.0"
    exit 1
fi

USERNAME=$1
VERSION=${2:-latest}

echo "🐳 Building Docker Images"
echo "========================="
echo "Username: $USERNAME"
echo "Version: $VERSION"
echo ""

# Build backend image
echo "Building backend image..."
docker build -t $USERNAME/employee-backend:$VERSION \
             -t $USERNAME/employee-backend:latest \
             -f my-app/dockerfile .
echo "✅ Backend image built"

# Build frontend image
echo "Building frontend image..."
docker build -t $USERNAME/employee-frontend:$VERSION \
             -t $USERNAME/employee-frontend:latest \
             -f Dockerfile.frontend .
echo "✅ Frontend image built"

# Optional: Push to Docker Hub
read -p "Do you want to push images to Docker Hub? (y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo ""
    echo "🚀 Pushing images to Docker Hub..."
    
    docker push $USERNAME/employee-backend:$VERSION
    docker push $USERNAME/employee-backend:latest
    echo "✅ Backend image pushed"
    
    docker push $USERNAME/employee-frontend:$VERSION
    docker push $USERNAME/employee-frontend:latest
    echo "✅ Frontend image pushed"
    
    echo ""
    echo "Update Kubernetes deployment to use:"
    echo "  image: $USERNAME/employee-backend:$VERSION"
    echo "  image: $USERNAME/employee-frontend:$VERSION"
fi

echo ""
echo "✅ Build completed!"
echo ""
echo "Local images:"
docker images | grep employee-
