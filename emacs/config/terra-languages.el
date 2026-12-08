;;; terra-languages.el --- Tree-sitter, Eglot, and toggleable Flymake -*- lexical-binding: t; -*-
;;; Commentary:
;;; Code:

(require 'treesit)
(require 'eglot)
(require 'flymake)

(setq treesit-auto-install-grammar 'ask
      treesit-enabled-modes t)

(dolist (entry
         '((c-mode       . c-ts-mode)
           (c++-mode     . c++-ts-mode)
           (java-mode    . java-ts-mode)
           (rust-mode    . rust-ts-mode)
           (python-mode  . python-ts-mode)
           (js-mode      . js-ts-mode)
           (js-json-mode . json-ts-mode)
           (json-mode    . json-ts-mode)
           (css-mode     . css-ts-mode)
           (html-mode    . html-ts-mode)
           (sh-mode      . bash-ts-mode)))
  (let ((old (car entry))
        (new (cdr entry)))
    (when (and (fboundp new)
               (boundp (intern (format "%s-hook" old))))
      (add-to-list 'major-mode-remap-alist (cons old new)))))

(when (fboundp 'treesit-major-mode-setup)
  (treesit-major-mode-setup))

;; Run Flymake normally after short pauses and on save, with a toggle to hide.
(setq flymake-no-changes-timeout 0.5
      flymake-start-on-flymake-mode t
      flymake-start-on-save-buffer t
      flymake-fringe-indicator-position 'right-fringe)

(defvar-local terra--flymake-hidden nil
  "Non-nil when Flymake diagnostics are temporarily hidden in this buffer.")

;; --- Floating diagnostic childframe (VS Code-style diagnostic hover) ---

(defvar terra--diag-frame nil
  "Childframe used to display Flymake diagnostics near point.")

(defconst terra--diag-buffer-name " *terra-diagnostic*"
  "Buffer name for floating Flymake diagnostic popups.")

(defun terra/hide-diagnostic-popup ()
  "Hide the floating Flymake diagnostic childframe if visible."
  (interactive)
  (when (and (frame-live-p terra--diag-frame)
             (frame-visible-p terra--diag-frame))
    (make-frame-invisible terra--diag-frame)))

(defun terra/--format-diagnostics (diags)
  "Format a list of Flymake DIAGS into a readable string."
  (mapconcat
   (lambda (d)
     (let* ((type (flymake-diagnostic-type d))
            (sev-num (or (get type 'flymake-severity) 0))
            (severity (cond
                       ((eq type :error) "ERROR")
                       ((eq type :warning) "WARN")
                       ((eq type :note) "NOTE")
                       ((>= sev-num 50) "ERROR")
                       ((>= sev-num 20) "WARN")
                       (t "NOTE")))
            (msg (string-trim (flymake-diagnostic-text d))))
       (format "[%s] %s" severity msg)))
   diags
   "\n\n"))

(defun terra/show-diagnostic-at-point ()
  "Show Flymake diagnostics for the current line in a floating childframe."
  (interactive)
  (unless (display-graphic-p)
    (user-error "Floating diagnostic childframes require a GUI frame"))
  (let* ((diags (or (flymake-diagnostics (point) (min (point-max) (1+ (point))))
                    (flymake-diagnostics (line-beginning-position) (line-end-position)))))
    (if (null diags)
        (progn
          (terra/hide-diagnostic-popup)
          (message "No diagnostics on this line"))
      (let* ((buf (get-buffer-create terra--diag-buffer-name))
             (parent (selected-frame))
             (coords (window-absolute-pixel-position (point)))
             (x (max 0 (+ (or (car coords) 0) 12)))
             (y (max 0 (+ (or (cdr coords) 0) (frame-char-height parent) 6))))
        (with-current-buffer buf
          (let ((inhibit-read-only t))
            (erase-buffer)
            (insert (terra/--format-diagnostics diags))
            (goto-char (point-min)))
          (visual-line-mode 1)
          (setq-local cursor-type nil
                      mode-line-format nil))
        (unless (frame-live-p terra--diag-frame)
          (setq terra--diag-frame
                (make-frame
                 `((parent-frame . ,parent)
                   (no-accept-focus . t)
                   (no-focus-on-map . t)
                   (minibuffer . nil)
                   (undecorated . t)
                   (internal-border-width . 8)
                   (left . ,x)
                   (top . ,y)
                   (width . 64)
                   (height . 6)
                   (visibility . nil)
                   (cursor-type . nil)
                   (menu-bar-lines . 0)
                   (tool-bar-lines . 0)
                   (tab-bar-lines . 0)
                   (skip-taskbar . t)))))
        (let ((win (frame-root-window terra--diag-frame)))
          (set-window-buffer win buf)
          (set-window-dedicated-p win t)
          (set-frame-position terra--diag-frame x y)
          (fit-frame-to-buffer terra--diag-frame 14 4 72 30))
        (make-frame-visible terra--diag-frame)
        (add-hook 'post-command-hook #'terra/--maybe-hide-diag-on-move)))))

(defun terra/--maybe-hide-diag-on-move ()
  "Hide diagnostic childframe after moving away from the command that opened it."
  (unless (memq this-command '(terra/show-diagnostic-at-point
                              terra/goto-next-error
                              terra/goto-prev-error))
    (terra/hide-diagnostic-popup)
    (remove-hook 'post-command-hook #'terra/--maybe-hide-diag-on-move)))

(defun terra/goto-next-error ()
  "Jump to the next Flymake diagnostic and show it in a floating popup."
  (interactive)
  (setq terra--flymake-hidden nil)
  (unless flymake-mode
    (flymake-mode 1))
  (flymake-goto-next-error 1 nil t)
  (terra/show-diagnostic-at-point))

(defun terra/goto-prev-error ()
  "Jump to the previous Flymake diagnostic and show it in a floating popup."
  (interactive)
  (setq terra--flymake-hidden nil)
  (unless flymake-mode
    (flymake-mode 1))
  (flymake-goto-prev-error 1 nil t)
  (terra/show-diagnostic-at-point))

(defun terra/flymake-toggle ()
  "Toggle Flymake diagnostic display on or off in the current buffer."
  (interactive)
  (if flymake-mode
      (progn
        (setq terra--flymake-hidden t)
        (terra/hide-diagnostic-popup)
        (flymake-mode -1)
        (message "Flymake diagnostics hidden"))
    (setq terra--flymake-hidden nil)
    (flymake-mode 1)
    (message "Flymake diagnostics shown")))

;; --- Floating hover docs via eldoc-box (loaded on demand) ---

(use-package eldoc-box
  :commands (eldoc-box-help-at-point eldoc-box-hover-mode eldoc-box-hover-at-point-mode)
  :custom
  (eldoc-box-max-pixel-width 700)
  (eldoc-box-max-pixel-height 450)
  (eldoc-box-only-multi-line nil))

;; Eglot setup (opt-in per programming buffer, excluding Emacs Lisp).
(setq eglot-code-action-indications nil
      eglot-report-progress nil
      eglot-max-file-watches 2500)

(with-eval-after-load 'eglot
  (dolist (cap '(:inlayHintProvider
                 :documentOnTypeFormattingProvider
                 :documentHighlightProvider))
    (add-to-list 'eglot-ignored-server-capabilities cap)))

(add-to-list 'eglot-server-programs
             '((c-mode c-ts-mode c++-mode c++-ts-mode) . ("clangd")))
(add-to-list 'eglot-server-programs
             '((java-mode java-ts-mode) . ("jdtls")))

(defun terra/eglot-ensure ()
  "Start Eglot in non-Elisp programming buffers when available."
  (when (and (derived-mode-p 'prog-mode)
             (not (derived-mode-p 'emacs-lisp-mode)))
    (condition-case err
        (eglot-ensure)
      (error
       (message "Eglot not started: %s" (error-message-string err))))))

(add-hook 'prog-mode-hook #'terra/eglot-ensure)

(setq c-default-style "bsd"
      c-basic-offset 8)

(defun terra/format-buffer ()
  "Format the current buffer via Eglot when active."
  (interactive)
  (if (and (fboundp 'eglot-format-buffer)
           (eglot-managed-p))
      (eglot-format-buffer)
    (user-error "No formatter available for this buffer")))

(global-set-key (kbd "S-<f8>")  #'terra/goto-prev-error)
(global-set-key (kbd "<f7>")    #'terra/goto-prev-error)
(global-set-key (kbd "<f8>")    #'terra/goto-next-error)
(global-set-key (kbd "<f5>")    #'terra/flymake-toggle)
(global-set-key (kbd "<f2>")    #'eglot-rename)
(global-set-key (kbd "C-c r")   #'eglot-rename)
(global-set-key (kbd "C-c f")   #'terra/format-buffer)
(global-set-key (kbd "C-c d")   #'terra/show-diagnostic-at-point)
(global-set-key (kbd "C-c C-f") #'eldoc-box-help-at-point)

(provide 'terra-languages)
;;; terra-languages.el ends here
