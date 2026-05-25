# dotfiles

## Install

Install directly with `curl`:

```bash
curl -fsSL https://raw.githubusercontent.com/Smyrnis/dev/main/install.sh | bash
```

Or clone the repo and run the installer:

```bash
git clone https://github.com/Smyrnis/dev.git ~/dev
cd ~/dev
bash install.sh
```

## Optional Extras

Extras are disabled by default. To install them, uncomment these lines in `install.sh`:

```bash
# log "Installing extras..."
# bash "$DOTFILES_DIR/packages/extras.sh" "$DISTRO"
```

Then run:

```bash
bash install.sh
```

## Uninstall

```bash
bash uninstall.sh
```

# Testing
