;;; completion.el --- minibuffer completion stack -*- lexical-binding: t; -*-

(use-package vertico
  :init (vertico-mode))

(use-package orderless
  :custom
  (completion-styles '(orderless basic))
  ;; Files keep partial-completion (~/.e/i<TAB>); Eglot candidates are
  ;; matched by orderless too.
  (completion-category-overrides '((file (styles basic partial-completion))
                                   (eglot (styles orderless basic))
                                   (eglot-capf (styles orderless basic)))))

(use-package marginalia
  :init (marginalia-mode))

(use-package consult
  :bind (("C-s"     . consult-line)
         ("C-x b"   . consult-buffer)
         ("M-y"     . consult-yank-pop)
         ("M-g g"   . consult-goto-line)
         ("M-g i"   . consult-imenu)
         ("M-s r"   . consult-ripgrep)
         ("M-s g"   . consult-grep)
         ("M-s f"   . consult-fd))
  :custom
  (consult-buffer-filter (list "\\` " rc/internal-buffer-regexp))
  ;; TAB completes in-buffer (Eglot candidates) through the minibuffer UI.
  (completion-in-region-function #'consult-completion-in-region))

(use-package embark
  :bind (("C-."   . embark-act)
         ("C-;"   . embark-dwim)
         ("C-h B" . embark-bindings)))

(use-package embark-consult
  :after (embark consult)
  :hook (embark-collect-mode . consult-preview-at-point-mode))

;; Built in since Emacs 30.
(use-package which-key
  :ensure nil
  :custom (which-key-idle-delay 0.8)
  :init (which-key-mode))

(setq tab-always-indent 'complete)
