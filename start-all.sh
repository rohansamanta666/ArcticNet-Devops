#!/bin/bash
echo "========================================="
echo "    Starting ArcticNet Platform"
echo "========================================="

echo ""
echo "1. Starting Minikube..."
minikube start --driver=docker --memory=3500 --cpus=2

echo ""
echo "2. Starting Docker containers..."
cd ~/Desktop/"DevOps PROJECT"/arcticnet-app
docker-compose up -d

echo ""
echo "3. Starting ELK Stack..."
cd ~/Desktop/"DevOps PROJECT"
docker-compose -f elk-docker-compose.yml up -d

echo ""
echo "4. Starting Jenkins..."
brew services start jenkins-lts

echo ""
echo "5. Starting Vault..."
vault server -dev -dev-root-token-id="arcticnet-root-token" &
sleep 3
export VAULT_ADDR='http://127.0.0.1:8200'
export VAULT_TOKEN='arcticnet-root-token'
vault secrets enable -path=arcticnet kv-v2 2>/dev/null || true
vault kv put arcticnet/database username="researchuser" password="S3cur3ArcticPass" 2>/dev/null || true
vault kv put arcticnet/satellite api_key="SAT-ARCTIC-KEY-2024" endpoint="https://satellite.arcticnet.io" 2>/dev/null || true

echo ""
echo "6. Waiting for everything to be ready..."
sleep 20

echo ""
echo "7. Status check..."
docker ps --format "table {{.Names}}\t{{.Status}}"
kubectl get pods -n research

echo ""
echo "========================================="
echo "All services started! Access points:"
echo "  API:        http://localhost:8000"
echo "  Grafana:    http://localhost:3000"
echo "  Prometheus: http://localhost:9090"
echo "  Kibana:     http://localhost:5601"
echo "  Vault:      http://localhost:8200/ui"
echo "  Jenkins:    http://localhost:8080"
echo "========================================="
