#!/bin/bash
set -e
cd ~/onepage
git pull origin main
TOKEN=$(curl -s -X PUT "http://169.254.169.254/latest/api/token" -H "X-aws-ec2-metadata-token-ttl-seconds: 60")
ID=$(curl -s -H "X-aws-ec2-metadata-token: $TOKEN" http://169.254.169.254/latest/meta-data/instance-id)
docker build -t onepage:latest .
docker rm -f onepage 2>/dev/null || true
docker run -d --name onepage --restart unless-stopped -p 80:80 -e INSTANCE_LABEL="$ID" onepage:latest
sleep 3
echo "Instancia: $ID"
curl -s http://localhost | grep INSTANCE_LABEL
