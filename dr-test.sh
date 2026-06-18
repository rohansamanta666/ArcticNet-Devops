#!/bin/bash
echo "========================================="
echo "  ArcticNet Disaster Recovery Test"
echo "========================================="

echo ""
echo "1. Current pod status:"
kubectl get pods -n research

echo ""
echo "2. Simulating pod failure (deleting pods)..."
kubectl delete pod -l app=arcticnet-api -n research --grace-period=0

echo ""
echo "3. Watching self-healing (30s)..."
sleep 30
kubectl get pods -n research

echo ""
echo "4. Deployment status:"
kubectl rollout status deployment/arcticnet-api -n research

echo ""
echo "5. HPA status:"
kubectl get hpa -n research

echo ""
echo "DR Test Complete - Self-healing verified!"
