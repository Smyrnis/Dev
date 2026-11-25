;;; early-init.el --- startup optimizations and early UI -*- lexical-binding: t; -*-

;; Defer GC while loading the config, then restore a sane threshold.
(setq gc-cons-threshold most-positive-fixnum)
(add-hook 'emacs-startup-hook
          (lambda () (setq gc-cons-threshold (* 16 1024 1024))))

;; No toolbar, menubar or scrollbars (set before the first frame exists,
;; so there is no flash of UI).
(dolist (p '((tool-bar-lines . 0)
             (menu-bar-lines . 0)
             (vertical-scroll-bars . nil)
             (horizontal-scroll-bars . nil)))
  (push p default-frame-alist))

(setq inhibit-startup-screen t
      frame-inhibit-implied-resize t)

;; package.el activates installed packages itself before init.el runs
;; (package-enable-at-startup defaults to t), so init.el never calls
;; `package-initialize'.
