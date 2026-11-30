
# Deployment Guide

## Prerequisites

- Ubuntu Linux
- Docker Engine
- Docker Compose
- Git
- AWS account
- Jenkins
- K3s Kubernetes cluster

## Local Docker Deployment

Build the Docker image:

    ./scripts/build.sh

Start the application:

    docker compose up -d

Verify the container:

    docker ps

Check application health:

    ./scripts/health-check.sh

## Application Access

### Docker Deployment

    http://EC2-PUBLIC-IP

### Kubernetes NodePort Deployment

    http://EC2-PUBLIC-IP:30080

Ensure the EC2 security group allows the required inbound traffic.

## CI/CD Deployment

Jenkins Multibranch Pipeline is configured with GitHub.

1. Retrieve source code from GitHub.
2. Build the Docker image.
3. Authenticate with Docker Hub using Jenkins credentials.
4. Push the development image for the dev branch.
5. Push the production image for the master branch.

Kubernetes deployment is managed separately using K3s Kubernetes manifests.

## Kubernetes Deployment

Apply the Kubernetes manifest:

    sudo k3s kubectl apply -f kubernetes/deployment.yaml

Check the deployment:

    sudo k3s kubectl get deployments

Check the application Pods:

    sudo k3s kubectl get pods

Check the NodePort service:

    sudo k3s kubectl get services

The application is exposed through NodePort 30080.

## AWS Application Load Balancer

An internet-facing AWS Application Load Balancer provides public access to the Kubernetes application.

### Configuration

- Load Balancer: react-ecommerce-alb
- Listener: HTTP port 80
- Target Group: react-ecommerce-tg
- Target Type: Instance
- Target Port: 30080
- Health Check Protocol: HTTP
- Health Check Path: /
- Success Code: 200

### Traffic Flow

    Internet Users
          |
          v
    AWS Application Load Balancer
          |
          | HTTP :80
          v
    EC2 Instance :30080
          |
          v
    Kubernetes NodePort Service
          |
          v
    React E-commerce Pod :80

### Public Application URL

    http://react-ecommerce-alb-430998127.ap-south-1.elb.amazonaws.com

The ALB forwards HTTP requests to the EC2 instance on port 30080. Kubernetes NodePort routes the requests to the React application Pod.

## Monitoring

Amazon CloudWatch monitors EC2 CPU utilization.

- Alarm: React-Ecommerce-EC2-High-CPU
- Metric: CPUUtilization
- Threshold: Greater than 80%
- Evaluation period: 5 minutes
- Notification service: Amazon SNS
- Email subscription: Confirmed

## Rollback

Use a previously published Docker image tag and update the Kubernetes deployment to that image.

Example:

    sudo k3s kubectl set image deployment/react-ecommerce ecommerce=shabarirajan/react-ecommerce-dev:PREVIOUS_TAG

Verify the rollout:

    sudo k3s kubectl rollout status deployment/react-ecommerce
