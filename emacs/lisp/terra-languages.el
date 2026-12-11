;;; terra-languages.el --- Deferred Tree-sitter, Eglot, and Flymake -*- lexical-binding: t; -*-
;;; Commentary:
;;; Code:

(setq treesit-font-lock-level 4
      c-default-style "bsd"
      c-basic-offset 8
      c-ts-mode-indent-style 'bsd
      c-ts-mode-indent-offset 8)

(with-eval-after-load 'treesit
  (add-to-list 'treesit-extra-load-path
               (expand-file-name "tree-sitter" user-emacs-directory)))

(use-package treesit-auto
  :hook (emacs-startup . global-treesit-auto-mode)
  :custom
  (treesit-auto-install nil) ; Avoid invoking cc on Windows; use prebuilt DLLs/SOs
  :config
  (treesit-auto-add-to-auto-mode-alist 'all))

(use-package flymake
  :ensure nil
  :hook (prog-mode . flymake-mode)
  :bind (:map prog-mode-map
              ("<f5>"  . flymake-mode)
              ("<f7>"  . flymake-goto-prev-error)
              ("<f8>"  . flymake-goto-next-error)
              ("S-<f8>" . flymake-goto-prev-error)
              ("C-c d" . consult-flymake))
  :custom
  (flymake-no-changes-timeout 0.5)
  (flymake-fringe-indicator-position 'right-fringe))

(use-package eldoc-box
  :bind ("C-c C-f" . eldoc-box-help-at-point)
  :custom
  (eldoc-box-max-pixel-width 700)
  (eldoc-box-max-pixel-height 450)
  (eldoc-box-only-multi-line nil))

(use-package eglot
  :ensure nil
  :hook ((c-ts-mode c++-ts-mode python-ts-mode rust-ts-mode java-ts-mode js-ts-mode)
         . eglot-ensure)
  :bind (:map eglot-mode-map
              ("<f2>"  . eglot-rename)
              ("C-c r" . eglot-rename)
              ("C-c f" . eglot-format-buffer)
              ("C-c a" . eglot-code-actions))
  :custom
  (eglot-autoshutdown t)
  (eglot-events-buffer-size 0)
  (eglot-code-action-indications nil)
  (eglot-report-progress nil)
  (eglot-max-file-watches 2500)
  (eglot-ignored-server-capabilities '(:inlayHintProvider
                                       :documentOnTypeFormattingProvider
                                       :documentHighlightProvider)))

(provide 'terra-languages)
;;; terra-languages.el ends heree
