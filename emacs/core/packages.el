;;; packages.el --- package management -*- lexical-binding: t; -*-

(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)

;; Only matters at install time: lets MELPA packages pull newer built-ins
;; (e.g. transient for Magit).
(setq package-install-upgrade-built-in t)

(require 'use-package)
;; Startup never installs anything.  Built-in packages are declared with
;; `:ensure nil'; everything else is installed by `rc/install-packages'.
(setq use-package-always-ensure nil)

(defun rc/install-packages ()
  "Refresh archives and install every package the modules declare.
Run once on a fresh machine:
  emacs --batch -l ~/.emacs.d/init.el -f rc/install-packages"
  (interactive)
  (package-refresh-contents)
  (let ((use-package-always-ensure t))
    (dolist (f rc/module-files)
      (rc/load "modules" f)))
  (message "Packages installed."))
