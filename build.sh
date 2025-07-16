#!/bin/bash

USER_NAME=$1

if [ -z "$USER_NAME" ]; then
    echo "Please provide a username as the first arguments."
    exit 1
fi

USER_ID=$(id -u $USER_NAME)
GROUP_ID=$(id -g $USER_NAME)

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
    -t sqiva-jenkins:latest -f Dockerfile.jenkins .