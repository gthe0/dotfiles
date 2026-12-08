;;; early-init.el --- Emacs 31.1 early init -*- lexical-binding: t; -*-
;;; Commentary:
;;; Code:

;; Load custom variables as early as possible so saved values in
;; `local/custom-vars.el' are present when `defcustom' evaluates.
(setq custom-file (locate-user-emacs-file "local/custom-vars.el"))
(make-directory (file-name-directory custom-file) t)
(load custom-file 'noerror 'nomessage)

(defcustom terra/avoid-flash-options
  '((enabled    . t)
    (mask-color . "#black"))
  "Options to avoid flash of light on Emacs startup.
- `enabled`: Whether to apply the startup mask.
- `mask-color`: Color used to mask the initial frame until startup finishes."
  :type '(alist :key-type symbol :value-type (choice boolean string))
  :group 'convenience)

;;; -------------------- PERFORMANCE & HACKS

;; Delay garbage collection while Emacs is booting
(setq gc-cons-threshold most-positive-fixnum
      gc-cons-percentage 0.6)

;; Restore sensible garbage collection defaults after booting
(add-hook 'after-init-hook
          (lambda ()
            (setq gc-cons-threshold (* 100 1024 1024)
                  gc-cons-percentage 0.1)))

;; Skip file-name-handler regexp matching while booting, then restore it
(defvar terra--file-name-handler-alist file-name-handler-alist)
(setq file-name-handler-alist nil)
(add-hook 'after-init-hook
          (lambda ()
            (setq file-name-handler-alist terra--file-name-handler-alist)))

;; Single VC backend speeds up startup and file visits
(setq vc-handled-backends '(Git))

;; Avoid background native compilation when running on battery power
(setopt native-comp-async-on-battery-power nil)

;;; -------------------- STARTUP FRAME COLOR (AVOID FLASH)

(defvar terra--masked-mode-line-format nil
  "Saved `mode-line-format' while masking initial startup.")

(defun terra/apply-startup-mask ()
  "Mask initial GUI frame until `after-init-hook' restores normal faces."
  (when (and initial-window-system
             (alist-get 'enabled terra/avoid-flash-options))
    (setq terra--masked-mode-line-format (default-value 'mode-line-format))
    (setq-default mode-line-format nil)
    (let ((color (alist-get 'mask-color terra/avoid-flash-options)))
      (set-face-attribute 'default nil :background color :foreground color))))

(defun terra/reset-startup-mask ()
  "Undo the startup mask so the loaded theme repaints it."
  (when (and initial-window-system
             (alist-get 'enabled terra/avoid-flash-options))
    (when (null (default-value 'mode-line-format))
      (setq-default mode-line-format terra--masked-mode-line-format))
    (set-face-attribute 'default nil
                        :background 'unspecified :foreground 'unspecified)
    (let ((color (alist-get 'mask-color terra/avoid-flash-options)))
      (dolist (param '(background-color foreground-color))
        (when (equal (alist-get param default-frame-alist) color)
          (setq default-frame-alist
                (assq-delete-all param default-frame-alist)))))
    (custom-theme-recalc-face 'default)))

(terra/apply-startup-mask)
(add-hook 'after-init-hook #'terra/reset-startup-mask)

;;; -------------------- FRAME & UI DEFAULTS

(add-to-list 'default-frame-alist '(fullscreen . maximized))

(setq frame-resize-pixelwise t
      frame-inhibit-implied-resize t
      inhibit-startup-message t
      inhibit-startup-echo-area-message user-login-name
      inhibit-compacting-font-caches t
      warning-minimum-level :error
      warning-suppress-types '((lexical-binding))
      frame-title-format
      '(:eval
        (let ((project (project-current)))
          (if project
              (concat "Emacs - [p] " (project-name project))
              (concat "Emacs - " (buffer-name))))))

(when (eq system-type 'darwin)
  (setq ns-use-proxy-icon nil))

(if (fboundp 'menu-bar-mode)  (menu-bar-mode -1))
(if (fboundp 'scroll-bar-mode) (scroll-bar-mode -1))
(if (fboundp 'tool-bar-mode)   (tool-bar-mode -1))
(if (fboundp 'tooltip-mode)    (tooltip-mode -1))
(if (fboundp 'fringe-mode)     (fringe-mode -1))

;; Optional user overrides, loaded only if present
(load (locate-user-emacs-file "private-early-init") 'noerror 'nomessage)

(provide 'early-init)
;;; early-init.el ends here
