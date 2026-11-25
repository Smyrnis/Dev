#!/usr/bin/env bash

describe_fn gh_ubuntu "add GitHub's apt repository, install gh (newer than Ubuntu's own package)"

gh_ubuntu() {
  install_from_apt_repo github-cli \
    https://cli.github.com/packages/githubcli-archive-keyring.gpg \
    "deb [arch=$(dpkg --print-architecture) signed-by={keyring}] https://cli.github.com/packages stable main" \
    gh
}
