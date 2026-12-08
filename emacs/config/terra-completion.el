;;; terra-completion.el --- Vertico, Orderless, Marginalia, Consult, Corfu, Cape -*- lexical-binding: t; -*-
;;; Commentary:
;;; Code:

(setq completion-cycle-threshold 3
      completion-ignore-case t
      read-buffer-completion-ignore-case t
      read-file-name-completion-ignore-case t
      tab-always-indent 'complete)

(use-package vertico
  :init
  (vertico-mode 1))

(use-package orderless
  :custom
  (completion-styles '(orderless basic))
  (completion-category-defaults nil)
  (completion-category-overrides
   '((file (styles orderless partial-completion))
     (project-file (styles orderless partial-completion))
     (command (styles orderless basic))
     (symbol (styles orderless basic))
     (variable (styles orderless basic))
     (function (styles orderless basic)))))

(use-package marginalia
  :init
  (marginalia-mode 1))

(use-package consult
  :bind (("C-x b"   . consult-buffer)
         ("C-x 4 b" . consult-buffer-other-window)
         ("C-x r b" . consult-bookmark)
         ("C-x C-b" . ibuffer)
         ("C-c C-d" . consult-flymake)
         ("M-s r"   . consult-ripgrep)
         ("M-s m"   . consult-mark)
         ("M-g i"   . consult-imenu)
         ("M-g I"   . consult-imenu-multi)
         ("M-g e"   . consult-compile-error)
         ("M-y"     . consult-yank-pop))
  :init
  (setq register-preview-delay 0.5
        register-preview-function #'consult-register-format)
  (advice-add #'register-preview :override #'consult-window-preview))

(use-package corfu
  :custom
  (corfu-auto t)
  (corfu-auto-prefix 4)
  (corfu-cycle t)
  (corfu-preview-current t)
  (corfu-scroll-margin 5)
  (corfu-count 10)
  (corfu-preselect 'first)
  :init
  (global-corfu-mode 1))

(use-package cape
  :init
  (add-hook 'completion-at-point-functions #'cape-dabbrev)
  (add-hook 'completion-at-point-functions #'cape-file))

(provide 'terra-completion)
;;; terra-completion.el ends here

