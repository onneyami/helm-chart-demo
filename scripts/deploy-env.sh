#!/bin/bash
ENV=${1:-dev}
NAMESPACE=${2:-myapp-$ENV}

echo "Deploying to environment: $ENV"

kubectl create namespace $NAMESPACE --dry-run=client -o yaml | kubectl apply -f -

helm upgrade --install myapp-$ENV ./helm/myapp \
  --namespace $NAMESPACE \
  -f ./helm/myapp/values-$ENV.yaml \
  --wait

echo "Deployment complete. Get the app URL:"
kubectl get ingress -n $NAMESPACE