#!/usr/bin/env bash

describe_fn postgresql_arch "install postgresql, initialise its data directory, enable postgresql.service"

postgresql_arch() {
  install_pacman postgresql
  if sudo -n test -f /var/lib/postgres/data/PG_VERSION 2>/dev/null; then
    log "postgresql data directory already initialised"
  else
    run sudo -iu postgres initdb -D /var/lib/postgres/data
  fi
  enable_service postgresql.service
}
