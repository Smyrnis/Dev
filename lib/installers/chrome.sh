#!/usr/bin/env bash

describe_fn chrome_ubuntu "add Google's apt repository, install google-chrome-stable"

chrome_ubuntu() {
  install_from_apt_repo google-chrome \
    https://dl.google.com/linux/linux_signing_key.pub \
    "deb [arch=amd64 signed-by={keyring}] https://dl.google.com/linux/chrome/deb/ stable main" \
    google-chrome-stable
}
