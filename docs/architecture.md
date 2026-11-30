# System Architecture

## Overview

The React E-commerce application is packaged as a Docker image and deployed
through an automated CI/CD workflow.

## Deployment Flow

1. Developer pushes source changes to GitHub.
2. GitHub webhook triggers Jenkins.
3. Jenkins checks out the required branch.
4. Jenkins validates and builds the Docker image.
5. Docker image is pushed to Docker Hub.
6. Kubernetes pulls the image and deploys the application.
7. AWS Load Balancer exposes the application to users.

## Branch Strategy

### Development
- Branch: dev
- Docker Hub repository: dev
- Purpose: Development and testing.

### Production
- Branch: master
- Docker Hub repository: prod (private)
- Purpose: Production deployment.

## Monitoring

Amazon CloudWatch monitors infrastructure and application health.
CloudWatch Alarms evaluate configured health metrics.
Amazon SNS delivers notifications when configured alarms enter ALARM state.

## Infrastructure

- AWS EC2: Management and application infrastructure.
- Kubernetes: Container orchestration.
- AWS Load Balancer: External application access.
- Amazon CloudWatch: Monitoring and logs.
- Amazon SNS: Notifications.

## Security

- Keep secrets outside Git.
- Use appropriate IAM roles.
- Restrict SSH access to authorized IP addresses.
- Use private production image storage.
