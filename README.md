# React E-commerce – DevOps

## Project Overview

Deployment and automation of a React E-commerce application using Docker,
GitHub, Jenkins, Kubernetes and AWS.

## Architecture

Developer → GitHub → Jenkins → Docker Build → Docker Hub
→ Kubernetes → AWS Load Balancer → End Users

Monitoring: Amazon CloudWatch and CloudWatch Alarms.

## Technology Stack

- ReactJS production build
- Docker and Docker Compose
- Bash scripting
- Git and GitHub
- Docker Hub
- Jenkins CI/CD
- Kubernetes
- AWS EC2
- AWS Application Load Balancer
- Amazon CloudWatch
- Amazon SNS

## Project Structure

- build/: React production files
- Dockerfile: Container image configuration
- docker-compose.yml: Local container deployment
- scripts/: Build, deploy and health-check scripts
- jenkins/: Jenkins pipeline configuration
- kubernetes/: Kubernetes manifests
- monitoring/cloudwatch/: Monitoring documentation
- docs/: Architecture and deployment documentation
- docs/screenshots/: Project evidence

## Local Deployment

Build the image:

    ./scripts/build.sh

Deploy the application:

    ./scripts/deploy.sh

Check application health:

    ./scripts/health-check.sh

Application URL:

    http://localhost

## CI/CD

- dev branch: Builds and publishes development Docker images.
- master branch: Builds and publishes production Docker images.
- Jenkins Multibranch Pipeline automatically detects branch changes.
- Jenkins builds Docker images and pushes them to Docker Hub.
- Kubernetes deployment is managed separately using K3s manifests.

## Monitoring

Amazon CloudWatch monitors EC2 infrastructure metrics.

- Metric: EC2 CPU Utilization
- Alarm: React-Ecommerce-EC2-High-CPU
- Threshold: Greater than 80%
- Evaluation period: 5 minutes
- Notification service: Amazon SNS
- SNS email subscription: Confirmed

CloudWatch provides infrastructure-level monitoring and CPU threshold notifications.

## Security

- Credentials must not be committed to GitHub.
- Environment files and private keys are excluded using .gitignore.
- Production Docker Hub repository will be private.

## Deployment Status

| Component | Status |
|---|---|
| React E-commerce application | Deployed |
| Docker image build | Successful |
| Docker Compose | Configured |
| GitHub dev branch | Pushed |
| GitHub master branch | Pushed |
| Docker Hub dev image | Public |
| Docker Hub prod image | Private |
| Jenkins CI/CD | Successful |
| K3s Kubernetes cluster | Ready |
| Kubernetes Deployment | Running |
| Kubernetes NodePort Service | Active |
| AWS CloudWatch CPU alarm | Configured |
| SNS email notifications | Confirmed |
| AWS Application Load Balancer | Active |
| ALB HTTP Listener (Port 80) | Configured |
| ALB Target Group | Healthy |
| Public Application Access through ALB | Verified |


## Application URLs

- Docker deployment: http://13.201.23.32
- Kubernetes deployment: http://13.201.23.32:30080
- Jenkins dashboard: http://13.201.23.32:8082

## Monitoring

AWS CloudWatch monitors EC2 CPU utilization.

- Alarm: React-Ecommerce-EC2-High-CPU
- Threshold: Greater than 80%
- Evaluation period: 5 minutes
- Notifications: Amazon SNS email

## Kubernetes

- Distribution: K3s
- Deployment: react-ecommerce
- Service: react-ecommerce-service
- Service type: NodePort
- NodePort: 30080


## AWS Application Load Balancer

An AWS Application Load Balancer (ALB) provides public access to the React E-commerce application and forwards incoming traffic to the Kubernetes NodePort service.

### Configuration

- Load Balancer: react-ecommerce-alb
- Type: Application Load Balancer
- Scheme: Internet-facing
- Listener: HTTP port 80
- Target Group: react-ecommerce-tg
- Target Type: Instance
- Target Port: 30080
- Health Check Path: /
- Target Health: Healthy

### Traffic Flow

Internet Users
    |
    v
AWS Application Load Balancer (HTTP:80)
    |
    v
EC2 Instance (HTTP:30080)
    |
    v
Kubernetes NodePort Service (30080)
    |
    v
React E-commerce Pod (Port 80)

### Application URL

http://react-ecommerce-alb-430998127.ap-south-1.elb.amazonaws.com

The ALB forwards incoming requests to the EC2 instance on port 30080, where the Kubernetes NodePort service routes traffic to the React application Pod.
