;;; languages.el --- major modes and per-language settings -*- lexical-binding: t; -*-

(use-package rust-mode
  :mode "\\.rs\\'"
  :hook (rust-mode . (lambda () (setq-local compile-command "cargo build"))))

(use-package php-mode
  :mode "\\.php\\'")

(use-package go-mode
  :mode "\\.go\\'"
  :hook (go-mode . (lambda () (setq-local compile-command "go build ./..."))))

(use-package typescript-mode
  :mode ("\\.ts\\'" "\\.tsx\\'")
  :custom (typescript-indent-level 2))

;; Built in: python-mode, js-mode (JS + JSX).
(use-package js
  :ensure nil
  :custom (js-indent-level 2))
