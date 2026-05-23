# dotfiles

My personal development environment. One script to install everything, one to remove it.

## Stack

| Tool | Purpose |
|------|---------|
| Ghostty | Terminal |
| zsh + oh-my-zsh | Shell |
| tmux | Session management |
| Zed | Editor (transitioning to Neovim) |
| Chrome | Browser (until Ladybird is stable) |

## Quick start

```bash
git clone https://github.com/YOURUSERNAME/dotfiles.git ~/dotfiles
cd ~/dotfiles
bash install.sh
```

## What it does

- Installs all packages via `apt` / `flatpak`
- Symlinks all configs to their correct locations
- Does **not** overwrite existing files — backs them up first

## Structure

```
dotfiles/
├── install.sh          # install everything
├── uninstall.sh        # remove everything
├── packages/
│   ├── terminal.sh     # ghostty + zsh + tmux
│   ├── editor.sh       # zed + neovim
│   └── extras.sh       # discord, spotify, docker, localsend
├── configs/
│   ├── ghostty/        # ghostty config
│   ├── zsh/            # .zshrc + aliases
│   ├── tmux/           # .tmux.conf
│   ├── zed/            # settings.json
│   └── nvim/           # init.lua + keymaps (later)
└── scripts/
    └── symlink.sh      # symlinking helper
```

## Individual installs

```bash
bash packages/terminal.sh
bash packages/editor.sh
bash packages/extras.sh
```
