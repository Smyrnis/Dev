#!/usr/bin/env bash
set -euo pipefail

echo "Setting up Mariadb"

if [[ ! -d /var/lib/mysql/mysql ]]; then
    sudo mariadb-install-db \
        --user=mysql \
        --basedir=/user \
        --datadir=/var/lib/mysql
fi

echo "Setting up PostgreSQL..."

if [[ ! -f /var/lib/postgres/data/PG_VERSION ]]; then
    sudo -u postgres initdb \
     -D /var/lib/postgres/data
fi

echo "Enabling services..."

SERVICES=(
    httpd
    mariadb
    postgresql
    docker
)

sudo systemctl enable --now "${SERVICES[@]}"

echo "Services configured successfully."
