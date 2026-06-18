#!/bin/bash
echo "Stopping all ArcticNet services..."

cd ~/Desktop/"DevOps PROJECT"/arcticnet-app
docker-compose down

cd ~/Desktop/"DevOps PROJECT"
docker-compose -f elk-docker-compose.yml down

brew services stop jenkins-lts

minikube stop

pkill vault 2>/dev/null || true

echo "All services stopped!"
