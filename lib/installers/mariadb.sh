#!/usr/bin/env bash

describe_fn mariadb_arch "install mariadb, initialise its data directory, enable mariadb.service"

mariadb_arch() {
  install_pacman mariadb
  if sudo -n test -d /var/lib/mysql/mysql 2>/dev/null; then
    log "mariadb data directory already initialised"
  else
    run sudo mariadb-install-db --user=mysql --basedir=/usr --datadir=/var/lib/mysql
  fi
  enable_service mariadb.service
}
