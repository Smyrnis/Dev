# Personal development environment

Last change 30/08/2026 check [Changelog](CHANGELOG.md)

Sets up a development machine on **Ubuntu** or **Arch**. Written in plain Bash so it runs on a fresh
install with nothing extra installed.

## Install the tools

```sh
./install.sh              # menu: type numbers to toggle, Enter to start
./install.sh --all        # everything, skip the menu
./install.sh --only basic,language,browser
./install.sh --list       # what each category installs on this distro
./install.sh --all -n     # dry run: show what would happen, change nothing
```

Before changing anything it shows exactly what it will do and waits for you to type `yes`
(`--yes` skips the question, e.g. for scripted runs). Run it as your normal user; it asks for the sudo
password once. It is safe to run again: anything
already installed is skipped, and if one item fails the rest still run and the failures are listed
at the end.

## Install a desktop (separate, manual)

```sh
./desktop.sh gnome        # Ubuntu: GNOME Tweaks, User Themes extension, the Smyrnis theme
./desktop.sh hyprland     # Arch: extras on top of archinstall's Hyprland profile + links hyprland/configs into ~/.config
./desktop.sh hyprland -n  # dry run
```

Like `install.sh`, it shows the plan first and only continues after you type `yes`.

### The GNOME theme

`./desktop.sh gnome` also builds `gnome-themes/`, links it to `~/.themes/Smyrnis`, links its GTK4 CSS into
`~/.config/gtk-4.0/`, enables the User Themes extension and switches to the theme. Log out and back in
once afterwards. To go back to Ubuntu's default look:

```sh
gsettings set org.gnome.desktop.interface gtk-theme Yaru-blue-dark
gsettings reset org.gnome.shell.extensions.user-theme name
rm ~/.config/gtk-4.0/gtk.css ~/.config/gtk-4.0/gtk-dark.css
```

## Adding or changing an app

Everything the installers do is listed in `packages.list` (and `desktop/*.list`), one app per line:

```text
@category    on|off   Description shown in the menu
category     name     <ubuntu method>     <arch method>
```

Methods:

| Method | Meaning |
|---|---|
| `apt:a,b` | `apt-get install a b` (Ubuntu) |
| `snap:name` / `snap:name+classic` | snap install (Ubuntu) |
| `pacman:a,b` | `pacman -S --needed a b` (Arch, official repos) |
| `aur:a` | `yay -S a` (Arch, AUR; yay is installed automatically the first time) |
| `fn:name` | a function in `lib/installers/<app>.sh`, for anything that needs more steps (extra apt repos, services, ...) |
| `-` | not available on that distro |

## Layout

| Path | What it is |
|---|---|
| `install.sh` | main installer |
| `desktop.sh` | GNOME / Hyprland installer |
| `packages.list`, `desktop/` | what gets installed |
| `lib/` | the installer code; `lib/installers/` has one file per app that needs special steps |
| `configs/` | personal configs (kitty) |
| `hyprland/` | Hyprland configs |
| `gnome-themes/` | GTK / GNOME Shell theme |

## Checking the scripts

```sh
shellcheck -x install.sh desktop.sh lib/*.sh lib/installers/*.sh
```
