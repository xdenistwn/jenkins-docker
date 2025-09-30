# Jenkins Docker
This project goal is to create a custom jenkins image that binds with user in the host OS and uses network mode host easily.

## Rules
- You need user in host os that will be use in jenkins container
- You need docker installed in host
- You need custom dir path that will bind mount into jenkins_home data

## How to create jenkins image
Goto your root jenkins-docker directory
```
cd /your_jenkins-docker_dir
```

Run build.sh (make sure have execute permission)
```
./build.sh USER_OWNER_HOST DOCKER_IMAGE_NAME DOCKER_IMAGE_VERSION
```

Run jenkins container
```
docker compose -f docker-compose.yml up -d
```