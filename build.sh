#!/bin/bash

USER_NAME=$1
IMAGE_NAME=$2
IMAGE_VERSION=$3

if [ -z "$USER_NAME" ]; then
    echo "[ERROR] Please provide a host username as the first arguments."
    exit 1
fi

if [ -z "$IMAGE_NAME" ]; then
    echo "[ERROR] Please provide a image_name as the second arguments."
    exit 1
fi

if [ -z "$IMAGE_VERSION" ]; then
    echo "[ERROR] Please provide a image_version as the third arguments."
    exit 1
fi

if [ ! -S /var/run/docker.sock ]; then
  echo "[ERROR] /var/run/docker.sock not found. Please install docker and start it first."
  exit 1
fi

USER_ID=$(id -u $USER_NAME)
GROUP_ID=$(id -g $USER_NAME)
DOCKER_GID=$(stat -c '%g' /var/run/docker.sock)

# create env file
echo -e "USER_NAME=$USER_NAME\n\
USER_ID=$USER_ID\n\
GROUP_NAME=$USER_NAME\n\
GROUP_ID=$GROUP_ID" > .env

# docker build
docker build \
    --build-arg USER_NAME=$USER_NAME \
    --build-arg USER_ID=$USER_ID \
    --build-arg GROUP_NAME=$USER_NAME \
    --build-arg GROUP_ID=$GROUP_ID \
    --build-arg DOCKER_GID=$DOCKER_GID \
    -t $IMAGE_NAME:$IMAGE_VERSION -f Dockerfile.jenkins .