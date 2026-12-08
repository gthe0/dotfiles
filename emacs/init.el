;;; init.el --- Emacs 31.1 entry point -*- lexical-binding: t; -*-
;;; Commentary:
;;; Code:

(unless (version<= "31.1" emacs-version)
  (error "This configuration requires Emacs 31.1 or newer"))

(defconst cfg-config-dir (expand-file-name "config/" user-emacs-directory))
(defconst cfg-local-dir  (expand-file-name "local/" user-emacs-directory))
(make-directory cfg-local-dir t)

(add-to-list 'load-path cfg-config-dir)
(when (boundp 'user-lisp-directory)
  (add-to-list 'load-path user-lisp-directory))

;; Restore file-name-handler-alist after early startup.
(when (boundp 'cfg--saved-file-name-handler-alist)
  (setq file-name-handler-alist cfg--saved-file-name-handler-alist)
  (makunbound 'cfg--saved-file-name-handler-alist))

(require 'package)
(setq package-archives
      '(("gnu"    . "https://elpa.gnu.org/packages/")
        ("nongnu" . "https://elpa.nongnu.org/nongnu/")
        ("melpa"  . "https://melpa.org/packages/")))
(package-initialize)

(require 'use-package)
(setq use-package-always-ensure t)

(when (and custom-file (file-exists-p custom-file))
  (load custom-file nil 'nomessage))

(dolist (mod '(terra-core
               terra-compile
               terra-completion
               terra-dired
               terra-editing
               terra-languages
               terra-shell
               terra-themes
               terra-embark
               terra-mc
               terra-windows))
  (require mod))

(add-hook 'emacs-startup-hook
          (lambda ()
            (setq gc-cons-threshold (* 16 1024 1024)
                  gc-cons-percentage 0.1)
            (message "Emacs ready in %.2fs with %d GCs"
                     (float-time (time-subtract after-init-time before-init-time))
                     gcs-done)))

;;; init.el ends here

