#!/usr/bin/env bash

describe_fn apache_arch "install apache, enable httpd.service"

apache_arch() {
  install_pacman apache
  enable_service httpd.service
}
