#!/bin/bash
set -euxo pipefail

export DEBIAN_FRONTEND=noninteractive

apt-get update -y
apt-get install -y docker.io

systemctl enable docker
systemctl start docker

usermod -aG docker ubuntu

docker volume create jenkins_home

docker run -d \
  --name jenkins \
  --restart unless-stopped \
  --user root \
  --publish 8080:8080 \
  --volume jenkins_home:/var/jenkins_home \
  --volume /var/run/docker.sock:/var/run/docker.sock \
  jenkins/jenkins:lts-jdk21