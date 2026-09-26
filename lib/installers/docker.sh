#!/usr/bin/env bash

describe_fn docker_ubuntu "add Docker's apt repository, install Docker Engine + compose + buildx, add you to the docker group"
describe_fn docker_arch "install docker, docker-compose, docker-buildx, enable docker.service, add you to the docker group"

docker_ubuntu() {
  local codename arch
  codename="$(. /etc/os-release && echo "$VERSION_CODENAME")"
  arch="$(dpkg --print-architecture)"
  install_from_apt_repo docker \
    https://download.docker.com/linux/ubuntu/gpg \
    "deb [arch=$arch signed-by={keyring}] https://download.docker.com/linux/ubuntu $codename stable" \
    docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
  docker_group
}

docker_arch() {
  install_pacman docker docker-compose docker-buildx
  enable_service docker.service
  docker_group
}

docker_group() {
  if id -nG "$USER" | tr ' ' '\n' | grep -qx docker; then
    log "$USER is already in the docker group"
    return 0
  fi
  log "Adding $USER to the docker group (log out and back in for it to apply)"
  run sudo usermod -aG docker "$USER"
}
