;;; git.el --- Magit -*- lexical-binding: t; -*-

(use-package magit
  :custom
  (magit-display-buffer-function #'magit-display-buffer-fullframe-status-v1)
  :bind (("C-x g"   . magit-status)
         ("C-c g s" . magit-status)
         ("C-c g l" . magit-log-current)
         ("C-c g d" . magit-diff-dwim)
         ("C-c g b" . magit-blame-addition)))
