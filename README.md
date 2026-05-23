# dotfiles

My personal development environment. One script to install everything, one to remove it.

Supports Ubuntu/Debian systems with `apt` and Arch systems with `pacman`.

## Stack

| Tool | Purpose |
|------|---------|
| Ghostty | Terminal |
| zsh + oh-my-zsh | Shell |
| tmux | Session management |
| Zed | Editor (transitioning to Neovim) |
| Chrome | Browser (until Ladybird is stable) |

## Quick start

Clone the repo if you want to inspect or edit it before installing:

```bash
git clone https://github.com/YOURUSERNAME/dotfiles.git ~/dotfiles
cd ~/dotfiles
bash install.sh
```

Or install directly with `curl`:

```bash
curl -fsSL https://raw.githubusercontent.com/Smyrnis/dev/main/install.sh | bash
```

## What it does

- Installs packages via `apt` or `pacman`
- Uses Flatpak for apps that are distributed best through Flathub
- Sets Ghostty as the default terminal on Ubuntu/GNOME and removes Ptyxis if it is installed
- Symlinks all configs to their correct locations
- Does **not** overwrite existing files — backs them up first with timestamped `.bak.*` names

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
│   └── nvim/           # modular Neovim config
└── scripts/
    ├── common.sh       # distro/package-manager helpers
    └── symlink.sh      # symlinking helper
```

## Individual installs

```bash
bash packages/terminal.sh
bash packages/editor.sh
bash packages/extras.sh
```
