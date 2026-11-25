# Emacs configuration

Modular, vanilla-Emacs-based setup for software development. Targets Emacs 29+
(developed on 31.1). No distribution; `package.el` + `use-package` only.

## Structure

```
~/.emacs.d/
├── early-init.el        GC tuning, no toolbar/menubar/scrollbars (before first frame)
├── init.el              loads core/*, then modules/*, then custom.el
├── custom.el            written by Emacs' Customize; don't edit by hand
├── core/
│   ├── packages.el      MELPA, use-package, `rc/install-packages`
│   ├── settings.el      general settings (backups dir, custom-file, ...)
│   ├── functions.el     `rc/format-buffer` and its formatter table
│   └── keybindings.el   the `C-c l` LSP prefix map
└── modules/
    ├── completion.el    Vertico, Orderless, Marginalia, Consult, Embark, Which-Key
    ├── editing.el       electric-pair, show-paren, recentf, save-place, winner, ...
    ├── appearance.el    Gruber Darker, Iosevka Nerd Font 18, line/column numbers
    ├── git.el           Magit (full-frame status)
    ├── project.el       built-in project.el
    ├── lsp.el           Eglot + the language-server table
    ├── diagnostics.el   Flymake
    ├── languages.el     rust-mode, php-mode, go-mode, typescript-mode, js/python
    └── terminal.el      vterm
```

Files are loaded with `load` (not `require`) because `modules/project.el` and
`modules/completion.el` would otherwise shadow Emacs' own files of the same name.
Load order is the lists `rc/core-files` / `rc/module-files` in `init.el`.

## Setup on a fresh machine

Startup never installs or refreshes packages. Install once:

```sh
emacs --batch --eval '(package-activate-all)' -l ~/.emacs.d/init.el -f rc/install-packages
```

(or `M-x rc/install-packages` inside Emacs). It loads every module with
`use-package-always-ensure` on, so the `use-package` declarations are the single
source of truth for the package list. Built-ins are declared with `:ensure nil`.

Installed from MELPA/NonGNU/GNU ELPA: `gruber-darker-theme`, `vertico`, `orderless`,
`marginalia`, `consult`, `embark`, `embark-consult`, `magit`, `rust-mode`,
`php-mode`, `go-mode`, `typescript-mode`, `vterm`.
Built in and just configured: `eglot`, `flymake`, `project`, `which-key`, `eldoc`, `xref`.

Optional tools used by Consult: `sudo apt install ripgrep fd-find`.

vterm builds a native module the first time you run it, which needs `cmake` and
`libvterm-dev` (plus a C compiler): `sudo apt install cmake libvterm-dev build-essential`.

### Font

Iosevka Nerd Font is applied only if installed (otherwise Emacs' default font is used,
no error). To install:

```sh
mkdir -p ~/.local/share/fonts && cd ~/.local/share/fonts
curl -LO https://github.com/ryanoasis/nerd-fonts/releases/latest/download/Iosevka.zip
unzip Iosevka.zip && fc-cache -f
```

## Language servers

An Emacs package does **not** install its server. Eglot starts automatically in a
buffer only if the server executable is on Emacs' `exec-path`; otherwise you get a
one-line message in the echo area and the buffer works as a plain editor.

| Language | Server | Ubuntu install |
|---|---|---|
| Rust | `rust-analyzer` | `rustup component add rust-analyzer` (formatting uses `rustfmt`) |
| PHP / Laravel | `intelephense --stdio` | `sudo npm i -g intelephense` |
| Python | `pyright-langserver --stdio` | `sudo npm i -g pyright` |
| JS / TS / JSX / TSX | `typescript-language-server --stdio` | `sudo npm i -g typescript typescript-language-server` |
| Go | `gopls` | `go install golang.org/x/tools/gopls@latest` |

Optional formatters (used by `C-c l f` when found, otherwise the server formats):

| For | Tool | Install |
|---|---|---|
| Python | `ruff format` | `pipx install ruff` |
| JS/TS | `prettier` (project-local `node_modules/.bin` wins) | `npm i -g prettier` |

Notes:
- If you launch Emacs from the desktop, it may not see `~/go/bin` or `~/.cargo/bin`.
  Add them to your login-shell PATH, or `(add-to-list 'exec-path "~/go/bin")`.
- Intelephense formatting is a paid-licence feature; the free tier gives everything else.
  Laravel-specific features (routes, Blade, Eloquent magic) are *not* provided by it.
- `.tsx` opens in `typescript-mode`, whose JSX highlighting is basic. The server
  still understands TSX fully.
- Pyright only type-checks; it has no formatter, hence the optional Ruff.

## Enabling and verifying Eglot

Eglot starts by itself on opening a file of a supported mode (it connects on your first
command in the buffer). To verify a server really works, don't trust that Eglot loaded:

1. Open a file in a project (a directory with `.git`, `Cargo.toml` ... see Project below).
2. The mode line shows `[eglot:project]`. `M-x eglot-events-buffer` shows the JSON-RPC traffic.
3. Put a type error in the file; Flymake should flag it (`C-c l e` lists it).
4. `C-c l d` on a symbol jumps to its definition.

Manual control: `M-x eglot` (start), `M-x eglot-shutdown`, `M-x eglot-reconnect`.
Servers are shut down with their last buffer (`eglot-autoshutdown`).

## Keybindings

LSP / diagnostics (global prefix `C-c l`; `C-c l` + Which-Key shows the list):

| Key | Action |
|---|---|
| `C-c l d` | go to definition (`xref-find-definitions`; `M-?` finds references) |
| `C-c l r` | rename symbol (`eglot-rename`) |
| `C-c l f` | format buffer (`rc/format-buffer`: Ruff/Prettier if installed, else Eglot) |
| `C-c l a` | code actions (`eglot-code-actions`) |
| `C-c l h` | documentation (`eldoc-doc-buffer`) |
| `C-c l e` | list diagnostics (`flymake-show-buffer-diagnostics`) |
| `C-c l n` / `C-c l p` | next / previous diagnostic |

Completion: `M-x` and the rest use Vertico. `TAB` completes at point (Eglot candidates,
shown through the minibuffer UI).

| Key | Action |
|---|---|
| `C-s` | `consult-line` |
| `C-x b` | `consult-buffer` |
| `M-y` | `consult-yank-pop` |
| `M-g g` / `M-g i` | goto line / imenu |
| `M-s r` / `M-s g` / `M-s f` | ripgrep / grep / fd |
| `C-.` / `C-;` | Embark act / dwim |

Buffers: `C-x b` (Consult) and `C-x C-b` (ibuffer) hide every `*name*` buffer
(`rc/internal-buffer-regexp` in `core/settings.el`). They aren't killed: type the full
name, e.g. `*Messages*`, at the `C-x b` prompt to open one. Magit buffers (`magit: foo`)
stay visible.

Terminal: `C-c t` opens vterm (`M-x vterm`). The buffer is named `vterm`, so it stays
listed in `C-x b`. `C-c C-t` toggles copy mode (to select and scroll like normal text).

Git: `C-x g` or `C-c g s` status, `C-c g l` log, `C-c g d` diff, `C-c g b` blame.

Project (built-in `C-x p` prefix): `f` find file, `b` buffers, `c` compile, `p` switch
project, `k` kill project buffers, `m` Magit (in the switch menu).

## Project

Uses built-in `project.el`: a project is a VCS root (`.git`). Eglot uses that root as the
LSP workspace. `C-x p c` runs `compile-command`, which is `cargo build` in Rust buffers and
`go build ./...` in Go buffers (edit it when prompted).

## Adding a language

1. Mode: in `modules/languages.el` add a `use-package` (or built-in mode) with `:mode`.
2. Server: add one line to `rc/lsp-servers` in `modules/lsp.el`:
   `(foo-mode "foo-language-server" "--stdio")`. That both registers the server with Eglot and
   auto-starts it when the executable exists.
3. Optional formatter: add `(foo-mode . ("fmt-tool" ... :file))` to `rc/formatters` in
   `core/functions.el`.
4. Run `M-x rc/install-packages` if step 1 needs a new package.

## Troubleshooting

- Init errors: `emacs --debug-init` gives a backtrace; `emacs -Q` confirms it's the config.
- A `use-package` warning "Cannot load X" at startup: package not installed, run
  `rc/install-packages`.
- "Eglot: `X` not found": install the server from the table above and make sure
  `M-: (executable-find "X")` returns a path inside Emacs.
- Server starts but nothing works: `M-x eglot-events-buffer`, `M-x eglot-stderr-buffer`.
- `Warning: setting attribute ':background' of face ...: nil value is invalid` at startup comes
  from the `gruber-darker-theme` package on new Emacs versions; it is harmless.
- Old configuration is backed up in `~/emacs-backup-*` (original `~/.emacs` and `~/rc.el`
  were moved there, because a `~/.emacs` file would shadow `~/.emacs.d/init.el`).
