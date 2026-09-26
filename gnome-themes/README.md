# Smyrnis

Personal GTK3/GTK4/GNOME Shell theme, based on [Juno](https://github.com/EliverLara/juno) by EliverLara (GPL-3.0).

Icons are **not** part of this theme — it keeps Ubuntu's default Yaru icons (`IconTheme=Yaru-blue-dark` in `index.theme`).

Widgets use Ubuntu's defaults instead of image files: checkboxes, radios and switches are drawn in CSS
(like Yaru), window buttons come from the icon theme, and the only GTK images are Yaru's
check / bullet / dash marks in `assets/`.

## Layout

| Path | What it styles |
|---|---|
| `gtk-3.0/` | GTK3 apps; `_colors.scss` here is the palette for GTK3 **and** GTK4 |
| `gtk-4.0/` | GTK4 / libadwaita apps |
| `gnome-shell/` | Top bar, overview, menus (needs the User Themes extension) |
| `assets/` | Yaru's symbolic check / bullet / dash marks (GPL-3.0, from yaru-theme-gtk) |

## Build

```sh
sudo apt install sassc
./build.sh            # or: ./build.sh gtk3 | gtk4 | shell
```

Uses `sassc` (libsass), like Yaru and Adwaita. Building GTK3 also reloads running GTK3 apps
(the theme is switched to Adwaita and straight back). GTK4 apps need a restart to pick up changes.

## Install

```sh
ln -s "$PWD" ~/.themes/Smyrnis
gsettings set org.gnome.desktop.interface gtk-theme "Smyrnis"
gsettings set org.gnome.shell.extensions.user-theme name "Smyrnis"

# GTK4/libadwaita apps ignore gtk-theme; load the CSS directly:
mkdir -p ~/.config/gtk-4.0
ln -sf "$PWD/gtk-4.0/gtk.css" ~/.config/gtk-4.0/gtk.css
ln -sf "$PWD/gtk-4.0/gtk-dark.css" ~/.config/gtk-4.0/gtk-dark.css
ln -sfn "$PWD/assets" ~/.config/assets   # the CSS references ../assets/ (check/radio marks)
```
