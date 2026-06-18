#!/bin/bash
echo "========================================="
echo "    ArcticNet Platform Status Check"
echo "========================================="

echo ""
echo "DOCKER CONTAINERS:"
docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"

echo ""
echo "KUBERNETES PODS:"
kubectl get pods -n research

echo ""
echo "HPA STATUS:"
kubectl get hpa -n research

echo ""
echo "API HEALTH:"
curl -s http://localhost:8000/health

echo ""
echo "========================================="
echo "Access Points:"
echo "  API:        http://localhost:8000"
echo "  Grafana:    http://localhost:3000  (admin/ArcticAdmin123)"
echo "  Prometheus: http://localhost:9090"
echo "  Kibana:     http://localhost:5601"
echo "  Vault:      http://localhost:8200/ui"
echo "  Jenkins:    http://localhost:8080"
echo "========================================="
