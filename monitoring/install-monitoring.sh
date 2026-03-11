#!/bin/bash

echo "Adding Prometheus Helm repo..."

helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo update

echo "Creating monitoring namespace..."

kubectl create namespace monitoring --dry-run=client -o yaml | kubectl apply -f -

echo "Installing Prometheus + Grafana + Alertmanager..."

helm upgrade --install monitoring prometheus-community/kube-prometheus-stack \
  --namespace monitoring \
  -f monitoring-values.yaml

echo "Applying custom alert rules..."

kubectl apply -f prometheus-alerts.yaml

echo "Monitoring stack installation complete."