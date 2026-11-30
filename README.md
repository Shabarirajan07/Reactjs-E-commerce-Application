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
