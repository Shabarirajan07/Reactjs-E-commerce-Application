# React E-commerce – DevOps Capstone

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

- dev branch: Build and publish development Docker images.
- master branch: Build and publish production Docker images.
- Jenkins will automate build, validation, image publishing and deployment.

## Monitoring

Amazon CloudWatch will be used for application and infrastructure monitoring.
CloudWatch Alarms and Amazon SNS will support downtime notifications.

## Security

- Credentials must not be committed to GitHub.
- Environment files and private keys are excluded using .gitignore.
- Production Docker Hub repository will be private.

## Project Status

Application containerization and local Docker deployment completed.
CI/CD, Kubernetes, AWS integration and CloudWatch configuration are pending.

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
