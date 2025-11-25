#!/bin/bash
set -eux

# install updates and docker
apt-get update -y
apt-get install -y docker.io awscli
systemctl enable --now docker

# create ec2-deploy.sh
cat > /home/ubuntu/ec2-deploy.sh <<'EOF'
#!/usr/bin/env bash
set -euo pipefail
IMAGE=$1
aws ecr get-login-password --region ${aws_region} | docker login --username AWS --password-stdin ${aws_account_id}.dkr.ecr.${aws_region}.amazonaws.com || true
if docker ps -a --format '{{.Names}}' | grep -q '^mirror-service$'; then
  docker rm -f mirror-service || true
fi
docker pull $IMAGE
docker run -d --name mirror-service --restart unless-stopped -p 80:4004 $IMAGE
EOF

chown ubuntu:ubuntu /home/ubuntu/ec2-deploy.sh
chmod +x /home/ubuntu/ec2-deploy.sh

# open port 80 in the instance's firewall (if ufw present)
if command -v ufw >/dev/null 2>&1; then
  ufw allow 80/tcp || true
fi