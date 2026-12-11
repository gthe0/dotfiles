;;; init.el --- Emacs 31.1 coding configuration -*- lexical-binding: t; -*-
;;; Commentary:
;;; Code:

(unless (version<= "31.1" emacs-version)
  (error "This configuration requires Emacs 31.1 or newer"))

;; Prefer overrides in user-lisp/ before base modules in lisp/.
(dolist (dir '("user-lisp" "lisp"))
  (add-to-list 'load-path (expand-file-name dir user-emacs-directory)))

(require 'package)
(setq package-archives
      '(("gnu"    . "https://elpa.gnu.org/packages/")
        ("nongnu" . "https://elpa.nongnu.org/nongnu/")
        ("melpa"  . "https://melpa.org/packages/")))
(package-initialize)

(require 'use-package)
(setq use-package-always-ensure t)

;; Core & UI modules
(dolist (mod '(terra-core
               terra-windows
               terra-completion
               terra-embark
               terra-dired
               terra-editing
               terra-meow
               terra-languages
               terra-compile))
  (require mod))

;; Optional personal overrides placed in user-lisp/local-overrides.el
(load (expand-file-name "user-lisp/local-overrides.el" user-emacs-directory)
      'noerror 'nomessage)

(add-hook 'emacs-startup-hook
          (lambda ()
            (setq gc-cons-threshold (* 16 1024 1024)
                  gc-cons-percentage 0.1)
            (message "Emacs ready in %.2fs with %d GCs"
                     (float-time (time-subtract after-init-time before-init-time))
                     gcs-done)))

(provide 'init)
;;; init.el ends here
