;;; settings.el --- general Emacs settings -*- lexical-binding: t; -*-

(setq custom-file (expand-file-name "custom.el" user-emacs-directory)
      ring-bell-function #'ignore
      use-short-answers t
      require-final-newline t
      sentence-end-double-space nil
      ;; Keep backups/auto-saves out of project trees.
      backup-directory-alist `(("." . ,(expand-file-name "backups/" user-emacs-directory)))
      auto-save-file-name-transforms `((".*" ,(expand-file-name "auto-save/" user-emacs-directory) t))
      create-lockfiles nil
      read-process-output-max (* 1024 1024)) ; LSP servers send big payloads

(make-directory (expand-file-name "backups/" user-emacs-directory) t)
(make-directory (expand-file-name "auto-save/" user-emacs-directory) t)

;; Internal buffers (*scratch*, *Messages*, *Help*, ...): hidden from `C-x b'
;; and `C-x C-b' lists.  They are not killed, and still open by typing the
;; full name at the `C-x b' prompt.
(defconst rc/internal-buffer-regexp "\\`\\*.*\\*\\'"
  "Matches buffer names of the form *name*.")

;; Indentation: no global tabs/spaces policy; each major mode keeps its own
;; convention (gofmt wants tabs, PSR-12 wants spaces, ...).  Only the width
;; fallback is set here.
(setq-default tab-width 4)
