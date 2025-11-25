#!/usr/bin/env bash
set -euo pipefail
IMAGE=${1:-}
if [ -z "$IMAGE" ]; then
  echo "Usage: ec2-deploy.sh <image:tag>" >&2
  exit 2
fi

# login to ECR
REGION=$(curl -s http://169.254.169.254/latest/dynamic/instance-identity/document | grep region | awk -F\" '{print $4}' ) || true
ACCOUNT_ID=$(aws sts get-caller-identity --query Account --output text 2>/dev/null || true)
if [ -n "$ACCOUNT_ID" ] && [ -n "$REGION" ]; then
  aws ecr get-login-password --region "$REGION" | docker login --username AWS --password-stdin "$ACCOUNT_ID".dkr.ecr."$REGION".amazonaws.com
fi

# pull new image
docker pull "$IMAGE"

# stop existing container if exists
if docker ps -a --format '{{.Names}}' | grep -q '^mirror-service$'; then
  docker rm -f mirror-service || true
fi

# run container
docker run -d \
  --name mirror-service \
  --restart unless-stopped \
  -p 80:4004 \
  "$IMAGE"

echo "Deployed $IMAGE"