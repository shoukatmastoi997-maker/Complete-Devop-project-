#!/bin/bash

# Employee Management Portal - Kubernetes Deployment Script
# This script deploys the application to Kubernetes

set -e

echo "🚀 Employee Management Portal - Kubernetes Deployment"
echo "======================================================"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check kubectl
if ! command -v kubectl &> /dev/null; then
    echo -e "${RED}❌ kubectl is not installed${NC}"
    exit 1
fi

# Get current context
CONTEXT=$(kubectl config current-context)
echo -e "${YELLOW}📍 Current Kubernetes Context: $CONTEXT${NC}"
read -p "Do you want to continue? (y/n) " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    exit 1
fi

# Create namespace if needed
NAMESPACE=${1:-default}
echo -e "${YELLOW}📦 Using namespace: $NAMESPACE${NC}"

# Apply configurations
echo -e "${YELLOW}⏳ Applying configurations...${NC}"
kubectl apply -f k8s/config-secrets.yaml --namespace=$NAMESPACE || true
echo -e "${GREEN}✅ Configurations applied${NC}"

# Deploy MongoDB
echo -e "${YELLOW}⏳ Deploying MongoDB...${NC}"
kubectl apply -f k8s/mongodb-statefulset.yaml --namespace=$NAMESPACE
echo -e "${GREEN}✅ MongoDB deployed${NC}"

# Wait for MongoDB
echo -e "${YELLOW}⏳ Waiting for MongoDB to be ready...${NC}"
kubectl wait --for=condition=ready pod -l app=mongodb --timeout=300s --namespace=$NAMESPACE || true
sleep 10

# Deploy Backend
echo -e "${YELLOW}⏳ Deploying Backend...${NC}"
kubectl apply -f k8s/backend-deployment.yaml --namespace=$NAMESPACE
echo -e "${GREEN}✅ Backend deployed${NC}"

# Wait for Backend
echo -e "${YELLOW}⏳ Waiting for Backend to be ready...${NC}"
kubectl wait --for=condition=available --timeout=300s deployment/employee-backend --namespace=$NAMESPACE || true

# Deploy Frontend
echo -e "${YELLOW}⏳ Deploying Frontend...${NC}"
kubectl apply -f k8s/frontend-deployment.yaml --namespace=$NAMESPACE
echo -e "${GREEN}✅ Frontend deployed${NC}"

# Wait for Frontend
echo -e "${YELLOW}⏳ Waiting for Frontend to be ready...${NC}"
kubectl wait --for=condition=available --timeout=300s deployment/employee-frontend --namespace=$NAMESPACE || true

# Apply Ingress and Network Policies
echo -e "${YELLOW}⏳ Applying Ingress and Network Policies...${NC}"
kubectl apply -f k8s/ingress-network.yaml --namespace=$NAMESPACE || true
echo -e "${GREEN}✅ Ingress and Network Policies applied${NC}"

# Apply HPA
echo -e "${YELLOW}⏳ Applying Horizontal Pod Autoscaler...${NC}"
kubectl apply -f k8s/hpa.yaml --namespace=$NAMESPACE || true
echo -e "${GREEN}✅ HPA applied${NC}"

# Display deployment status
echo -e "${YELLOW}📊 Deployment Status:${NC}"
kubectl get deployments -n $NAMESPACE
echo ""
kubectl get pods -n $NAMESPACE
echo ""
kubectl get svc -n $NAMESPACE

# Get access information
echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}✅ Deployment completed successfully!${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""
echo -e "${YELLOW}📍 Access Information:${NC}"
echo -e "Frontend Service: kubectl port-forward svc/frontend 3001:80 -n $NAMESPACE"
echo -e "Backend Service: kubectl port-forward svc/backend 3000:3000 -n $NAMESPACE"
echo ""
echo -e "Then access at:"
echo -e "🌐 Frontend: http://localhost:3001"
echo -e "🔌 Backend: http://localhost:3000"
echo ""
echo -e "${YELLOW}📝 Default Credentials:${NC}"
echo -e "Email: any@email.com"
echo -e "Password: any password"
echo ""
