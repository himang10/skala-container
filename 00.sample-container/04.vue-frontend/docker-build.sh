#!/bin/bash

IMAGE_NAME="vue-frontend"
VERSION="1.0"
#IS_CACHE="--no-cache"

# Docker 이미지 빌드
docker buildx build \
  --tag ${IMAGE_NAME}:${VERSION} \
  --file Dockerfile \
  --platform linux/amd64,linux/arm64 \
  ${IS_CACHE} .
