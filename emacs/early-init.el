;;; early-init.el --- Emacs 31.1 early init & theme -*- lexical-binding: t; -*-
;;; Commentary:
;;; Code:

;; Load saved custom variables early so defcustom forms see them
(setq custom-file (expand-file-name "local/custom-vars.el" user-emacs-directory))
(when (file-exists-p custom-file)
  (load custom-file 'noerror 'nomessage))

;;; -------------------- STARTUP PERFORMANCE

(setq gc-cons-threshold most-positive-fixnum
      gc-cons-percentage 0.6
      package-enable-at-startup nil)

(add-hook 'emacs-startup-hook
          (lambda ()
            (setq gc-cons-threshold (* 100 1024 1024)
                  gc-cons-percentage 0.1)))

;; Temporarily clear file-name-handler-alist during startup for faster loads
(defvar terra--file-name-handler-alist file-name-handler-alist)
(setq file-name-handler-alist nil)
(add-hook 'emacs-startup-hook
          (lambda ()
            (setq file-name-handler-alist terra--file-name-handler-alist)))

;; Keep VC focused on Git for faster file visits
(setq vc-handled-backends '(Git))

;; Avoid background native compilation on battery power
(setopt native-comp-async-on-battery-power nil)

;; Windows file and pipe I/O tuning
(when (eq system-type 'windows-nt)
  (setq w32-get-true-file-attributes nil
        w32-pipe-read-delay 0
        w32-pipe-buffer-size (* 64 1024)))

;;; -------------------- EARLY THEME (themes/vscode-dark-plus-theme.el)

(add-to-list 'custom-theme-load-path
             (expand-file-name "themes" user-emacs-directory))
(load-theme 'vscode-dark-plus t)

;; Re-enable once the GUI frame is created so Windows frame init cannot wipe faces
(add-hook 'window-setup-hook (lambda () (enable-theme 'vscode-dark-plus)))

;;; -------------------- FRAME & UI DEFAULTS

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

(add-to-list 'default-frame-alist '(fullscreen . maximized))

(when (eq system-type 'darwin)
  (setq ns-use-proxy-icon nil))

(if (fboundp 'menu-bar-mode)  (menu-bar-mode -1))
(if (fboundp 'scroll-bar-mode) (scroll-bar-mode -1))
(if (fboundp 'tool-bar-mode)   (tool-bar-mode -1))
(if (fboundp 'tooltip-mode)    (tooltip-mode -1))

;; Optional local overrides without noisy errors if absent
(load (expand-file-name "private-early-init.el" user-emacs-directory) 'noerror 'nomessage)

(provide 'early-init)
;;; early-init.el ends here
