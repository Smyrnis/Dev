;;; diagnostics.el --- Flymake -*- lexical-binding: t; -*-
;; Eglot feeds its diagnostics into Flymake; nothing extra needed.  Marks
;; stay in the fringe/underline only (no end-of-line text).  Navigate with
;; C-c l n / C-c l p, list with C-c l e.

(use-package flymake
  :ensure nil
  :hook (prog-mode . flymake-mode)
  :custom
  (flymake-show-diagnostics-at-end-of-line nil)
  (flymake-wrap-around nil))
