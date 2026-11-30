# Deployment Guide

## Prerequisites

- Ubuntu Linux
- Docker Engine
- Docker Compose
- Git
- AWS account

## Local Docker Deployment

Build:

    ./scripts/build.sh

Start:

    docker compose up -d

Verify:

    docker ps

Health check:

    ./scripts/health-check.sh

## Application Access

Open:

    http://EC2-PUBLIC-IP

Ensure the AWS security group allows inbound HTTP traffic on TCP port 80.

## CI/CD Deployment

Jenkins will:

1. Retrieve code from GitHub.
2. Validate the application configuration.
3. Build the Docker image.
4. Push the image to Docker Hub.
5. Deploy the selected image to Kubernetes.

## Monitoring

Use Amazon CloudWatch to monitor application and infrastructure health.

Configure CloudWatch Alarms and Amazon SNS for notifications.

## Rollback

Use a previously published Docker image tag and update the Kubernetes deployment to that image.
