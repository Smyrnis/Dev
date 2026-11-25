;;; functions.el --- custom functions -*- lexical-binding: t; -*-

(defvar rc/formatters
  '((python-mode     . ("ruff" "format" "--stdin-filename" :file "-"))
    (js-mode         . ("prettier" "--stdin-filepath" :file))
    (typescript-mode . ("prettier" "--stdin-filepath" :file)))
  "External formatters: (MAJOR-MODE . (EXECUTABLE ARG...)).
`:file' in ARGs is replaced by the buffer's file name.  A formatter is
used only when its executable is found (a project-local
node_modules/.bin wins); otherwise `rc/format-buffer' falls back to the
language server.")

(defun rc/formatter-command ()
  "Return (EXE . ARGS) for the current buffer, or nil."
  (when-let* ((spec (cdr (seq-find (lambda (e) (derived-mode-p (car e)))
                                   rc/formatters)))
              (exe (or (when-let* ((root (locate-dominating-file
                                          default-directory "node_modules/.bin")))
                         (let ((f (expand-file-name
                                   (concat "node_modules/.bin/" (car spec)) root)))
                           (and (file-executable-p f) f)))
                       (executable-find (car spec)))))
    (cons exe (mapcar (lambda (a) (if (eq a :file) (or buffer-file-name "stdin") a))
                      (cdr spec)))))

(defun rc/format-buffer ()
  "Format the buffer: external formatter if configured, else Eglot."
  (interactive)
  (if-let* ((cmd (rc/formatter-command)))
      (let ((out (generate-new-buffer " *rc-format*")))
        (unwind-protect
            (if (zerop (apply #'call-process-region (point-min) (point-max)
                              (car cmd) nil (list out nil) nil (cdr cmd)))
                (replace-buffer-contents out) ; keeps point and markers
              (user-error "%s failed (syntax error?)" (car cmd)))
          (kill-buffer out)))
    (eglot-format-buffer)))
