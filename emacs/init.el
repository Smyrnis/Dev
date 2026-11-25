;;; init.el --- entry point -*- lexical-binding: t; -*-

;; Plain `load' (not `require') on purpose: modules/project.el and
;; modules/completion.el would otherwise shadow Emacs' own project.el and
;; completion.el on the load-path.
(defconst rc/core-files '("packages" "settings" "functions" "keybindings"))
(defconst rc/module-files
  '("completion" "editing" "appearance" "git" "project"
    "lsp" "diagnostics" "languages" "terminal"))

(defun rc/load (dir name)
  "Load DIR/NAME.el from `user-emacs-directory'."
  (load (expand-file-name (concat dir "/" name) user-emacs-directory)
        nil 'nomessage))

(mapc (lambda (f) (rc/load "core" f)) rc/core-files)
(mapc (lambda (f) (rc/load "modules" f)) rc/module-files)

;; Customize output goes here, last, so it can override module defaults.
(load custom-file 'noerror 'nomessage)
