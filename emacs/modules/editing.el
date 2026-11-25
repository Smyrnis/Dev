;;; editing.el --- editing enhancements -*- lexical-binding: t; -*-

(use-package ibuffer
  :ensure nil
  :config
  ;; The variable is defined in ibuf-ext, which ibuffer loads lazily.
  (require 'ibuf-ext)
  (setopt ibuffer-never-show-predicates (list rc/internal-buffer-regexp)))

(electric-pair-mode 1)
(show-paren-mode 1)
(delete-selection-mode 1)
(save-place-mode 1)
(savehist-mode 1)                       ; remembers minibuffer history
(setq recentf-max-saved-items 200)
(recentf-mode 1)
(global-auto-revert-mode 1)
(winner-mode 1)
(when (fboundp 'repeat-mode) (repeat-mode 1))
