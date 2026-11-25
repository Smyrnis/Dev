;;; terminal.el --- vterm terminal emulator -*- lexical-binding: t; -*-
;; vterm compiles a small native module the first time it loads.  That needs
;; cmake and libvterm-dev (see README).

(use-package vterm
  :commands vterm
  :bind ("C-c t" . vterm)
  :custom
  (vterm-max-scrollback 10000)
  ;; No asterisks: `rc/internal-buffer-regexp' hides *name* buffers from
  ;; C-x b, and a terminal should stay listed.
  (vterm-buffer-name "vterm")
  ;; Build the module without asking on first use.
  (vterm-always-compile-module t)
  :hook (vterm-mode . (lambda () (display-line-numbers-mode 0))))
