;;; project.el --- built-in project.el -*- lexical-binding: t; -*-
;; Keys are the built-in C-x p prefix: f find file, b buffers, c compile,
;; p switch project, k kill project buffers.  Eglot uses the project root
;; as the LSP workspace automatically.

(use-package project
  :ensure nil
  :custom
  (project-switch-commands '((project-find-file "Find file")
                             (project-find-regexp "Find regexp")
                             (project-dired "Dired")
                             (magit-project-status "Magit" ?m)))
  (compilation-scroll-output 'first-error))
