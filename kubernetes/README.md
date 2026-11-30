# Kubernetes Deployment

## Overview
The React E-commerce application is deployed using K3s, a lightweight Kubernetes distribution.

## Cluster Details
- Platform: K3s
- Kubernetes Version: v1.37.2+k3s1
- Cluster Type: Single Node
- Node Status: Ready

## Deployment
- Deployment Name: react-ecommerce
- Container Image: shabarirajan/react-ecommerce-dev:latest
- Replicas: 1
- Container Port: 80
- Memory Request: 64Mi
- Memory Limit: 256Mi

## Service
- Service Name: react-ecommerce-service
- Service Type: NodePort
- Service Port: 80
- NodePort: 30080

## Application URL
http://13.201.23.32:30080

## Health Verification

Commands:

```bash
sudo k3s kubectl get nodes
sudo k3s kubectl get pods
sudo k3s kubectl get services
curl -I http://localhost:30080
