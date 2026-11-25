;;; lsp.el --- Eglot, the only LSP client -*- lexical-binding: t; -*-

(defvar rc/lsp-servers
  '((rust-mode       "rust-analyzer")
    (php-mode        "intelephense" "--stdio")
    (python-mode     "pyright-langserver" "--stdio")
    (js-mode         "typescript-language-server" "--stdio")
    (typescript-mode "typescript-language-server" "--stdio")
    (go-mode         "gopls"))
  "Major modes that auto-start Eglot: (MODE EXECUTABLE ARG...).
js-mode also covers JSX; typescript-mode also covers TSX.")

(defun rc/eglot-maybe ()
  "Start Eglot in this buffer if the language server is installed."
  (when-let* ((entry (seq-find (lambda (e) (derived-mode-p (car e)))
                               rc/lsp-servers)))
    (if (executable-find (cadr entry))
        (eglot-ensure)
      (message "Eglot: `%s' not found, no LSP here (see README)" (cadr entry)))))

(use-package eglot
  :ensure nil
  :commands (eglot eglot-ensure eglot-rename eglot-code-actions eglot-format-buffer)
  :init
  (dolist (e rc/lsp-servers)
    (add-hook (intern (format "%s-hook" (car e))) #'rc/eglot-maybe))
  :config
  (dolist (e rc/lsp-servers)
    (add-to-list 'eglot-server-programs (cons (car e) (cdr e))))
  (setq eglot-autoshutdown t))          ; kill server with its last buffer
