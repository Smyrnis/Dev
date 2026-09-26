#!/usr/bin/env bash

describe_fn valkey_arch "install valkey (the Redis replacement), enable valkey.service"

valkey_arch() {
  install_pacman valkey
  enable_service valkey.service
}
