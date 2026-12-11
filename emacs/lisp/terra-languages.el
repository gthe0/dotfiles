;;; terra-languages.el --- Eglot and Flymake (Tree-sitter paused) -*- lexical-binding: t; -*-
;;; Commentary:
;;; Code:

(setq treesit-font-lock-level 4
      treesit-enabled-modes nil
      treesit-auto-install-grammar 'never
      major-mode-remap-alist nil
      c-default-style "bsd"
      c-basic-offset 8
      c-ts-mode-indent-style 'bsd
      c-ts-mode-indent-offset 8)

(with-eval-after-load 'treesit
  (add-to-list 'treesit-extra-load-path
               (expand-file-name "tree-sitter" user-emacs-directory))
  (require 'terra-tree-sitter nil 'noerror))

;; Ensure .rs files have a major mode even without a Rust tree-sitter DLL.
(use-package rust-mode
  :defer t)

(use-package flymake
  :ensure nil
  :hook (prog-mode . flymake-mode)
  :bind (:map prog-mode-map
              ("<f5>"   . flymake-mode)
              ("<f7>"   . flymake-goto-prev-error)
              ("<f8>"   . flymake-goto-next-error)
              ("S-<f8>" . flymake-goto-prev-error)
              ("C-c d"  . consult-flymake))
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
  :hook ((c-mode c++-mode python-mode rust-mode java-mode js-mode)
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
                                       :documentOnTypeFormattingProvider)))

(provide 'terra-languages)
;;; terra-languages.el ends here
