;;; keybindings.el --- global shortcuts -*- lexical-binding: t; -*-

;; C-x C-b: ibuffer instead of the plain buffer list.
(keymap-global-set "C-x C-b" #'ibuffer)

;; C-c l: LSP / diagnostics prefix.  Eglot commands are autoloaded, and
;; they signal a clear error in buffers without a language server.
(defvar-keymap rc/lsp-map
  :doc "Language server and diagnostics commands."
  "d" #'xref-find-definitions
  "r" #'eglot-rename
  "f" #'rc/format-buffer
  "a" #'eglot-code-actions
  "h" #'eldoc-doc-buffer
  "e" #'flymake-show-buffer-diagnostics
  "n" #'flymake-goto-next-error
  "p" #'flymake-goto-prev-error)
(keymap-global-set "C-c l" rc/lsp-map)
