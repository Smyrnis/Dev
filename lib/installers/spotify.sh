#!/usr/bin/env bash

describe_fn spotify_ubuntu "add Spotify's apt repository, install spotify-client"

spotify_ubuntu() {
  install_from_apt_repo spotify \
    https://download.spotify.com/debian/pubkey_5384CE82BA52C83A.gpg \
    "deb [signed-by={keyring}] https://repository.spotify.com stable non-free" \
    spotify-client
}
