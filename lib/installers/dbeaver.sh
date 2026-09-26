#!/usr/bin/env bash

describe_fn dbeaver_ubuntu "add DBeaver's apt repository, install dbeaver-ce"

dbeaver_ubuntu() {
  install_from_apt_repo dbeaver \
    https://dbeaver.io/debs/dbeaver.gpg.key \
    "deb [signed-by={keyring}] https://dbeaver.io/debs/dbeaver-ce /" \
    dbeaver-ce
}
