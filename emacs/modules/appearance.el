;;; appearance.el --- theme, font and UI -*- lexical-binding: t; -*-

(use-package gruber-darker-theme
  :config (load-theme 'gruber-darker t))

;; Iosevka Nerd Font, 18pt.  Applied only if the font is installed, so a
;; missing font degrades to the default instead of erroring.
(defconst rc/font-family "Iosevka Nerd Font")
(when (and (display-graphic-p)
           (find-font (font-spec :family rc/font-family)))
  (set-face-attribute 'default nil :family rc/font-family :height 180))

(column-number-mode 1)
(global-display-line-numbers-mode 1)
;; (tool/menu/scroll bars are disabled in early-init.el)
