#!/bin/bash
set -euo pipefail

IMAGE_NAME="react-ecommerce"
TAG="${1:-latest}"

echo "Building React E-commerce Docker image..."

docker build -t "${IMAGE_NAME}:${TAG}" .

echo "Build completed successfully."
echo "Image: ${IMAGE_NAME}:${TAG}"
