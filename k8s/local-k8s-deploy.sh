#!/usr/bin/env bash
# Example local k8s deploy using minikube or kind
# Assumes image is pushed to a registry accessible by cluster, or use 'minikube docker-env' to load local image

CHART_DIR=chart/mirror-service
NAMESPACE=${1:-default}

helm upgrade --install mirror-service $CHART_DIR -n $NAMESPACE --create-namespace \
  --set image.repository=REPLACE_WITH_REGISTRY/myorg/mirror-service \
  --set image.tag=REPLACE_WITH_TAG

kubectl wait --for=condition=available deployment/mirror-service -n $NAMESPACE --timeout=120s

kubectl get ingress -n $NAMESPACE