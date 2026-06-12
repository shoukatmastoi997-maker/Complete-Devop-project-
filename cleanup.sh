#!/bin/bash

# Cleanup Kubernetes deployment
# Removes all resources related to employee portal

set -e

NAMESPACE=${1:-default}

echo "🗑️ Cleaning up Kubernetes Deployment"
echo "====================================="
echo "Namespace: $NAMESPACE"
echo ""

read -p "⚠️  Are you sure you want to delete all resources? (y/n) " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    exit 1
fi

echo ""
echo "Deleting resources..."

# Delete in reverse order of dependencies
kubectl delete -f k8s/hpa.yaml --namespace=$NAMESPACE --ignore-not-found=true
echo "✅ HPA deleted"

kubectl delete -f k8s/ingress-network.yaml --namespace=$NAMESPACE --ignore-not-found=true
echo "✅ Ingress and Network Policies deleted"

kubectl delete -f k8s/frontend-deployment.yaml --namespace=$NAMESPACE --ignore-not-found=true
echo "✅ Frontend deleted"

kubectl delete -f k8s/backend-deployment.yaml --namespace=$NAMESPACE --ignore-not-found=true
echo "✅ Backend deleted"

kubectl delete -f k8s/mongodb-statefulset.yaml --namespace=$NAMESPACE --ignore-not-found=true
echo "✅ MongoDB deleted"

kubectl delete -f k8s/config-secrets.yaml --namespace=$NAMESPACE --ignore-not-found=true
echo "✅ Config and Secrets deleted"

echo ""
echo "✅ Cleanup completed!"
echo ""
echo "Remaining resources in namespace $NAMESPACE:"
kubectl get all -n $NAMESPACE
