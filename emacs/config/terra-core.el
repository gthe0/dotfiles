;;; terra-core.el --- Core UI, encoding, history, and theme -*- lexical-binding: t; -*-
;;; Commentary:
;;; Code:

(prefer-coding-system 'utf-8)
(set-default-coding-systems 'utf-8)
(set-terminal-coding-system 'utf-8)
(set-keyboard-coding-system 'utf-8)
(set-selection-coding-system 'utf-8)
(set-file-name-coding-system 'utf-8)
(set-clipboard-coding-system 'utf-8)
(set-buffer-file-coding-system 'utf-8)
(set-language-environment "UTF-8")

(menu-bar-mode 1)
(tool-bar-mode -1)
(scroll-bar-mode -1)
(blink-cursor-mode -1)
(column-number-mode 1)
(global-display-line-numbers-mode 1)
(pixel-scroll-precision-mode 1)
(delete-selection-mode 1)
(electric-pair-mode 1)
(electric-indent-mode 1)
(global-auto-revert-mode 1)
(recentf-mode 1)
(savehist-mode 1)
(save-place-mode 1)
(which-key-mode 1)
(editorconfig-mode 1)

(setq-default indent-tabs-mode nil
              tab-width 8
              truncate-lines t
              bidi-display-reordering 'left-to-right
              bidi-paragraph-direction 'left-to-right
              cursor-in-non-selected-windows nil)

(setq display-line-numbers-type 'relative
      ring-bell-function #'ignore
      use-dialog-box nil
      use-short-answers t
      confirm-kill-emacs nil
      sentence-end-double-space nil
      require-final-newline t
      save-interprogram-paste-before-kill t
      select-enable-clipboard t
      mouse-yank-at-point t
      create-lockfiles nil
      auto-save-default nil
      make-backup-files nil
      scroll-conservatively 10
      scroll-margin 3
      scroll-preserve-screen-position t
      bidi-inhibit-bpa t
      redisplay-skip-fontification-on-input t
      highlight-nonselected-windows nil
      recentf-max-saved-items 300
      history-length 500
      save-place-forget-unreadable-files nil)

(defcustom terra/preferred-fonts '("Consolas" "Intel One Mono" "monospace")
  "Preferred editor fonts in priority order."
  :type '(repeat string)
  :group 'convenience)

(defcustom terra/font-size 13
  "Default editor font size in points."
  :type 'integer
  :group 'convenience)

(defun terra/apply-preferred-font ()
  "Apply the first available font in `terra/preferred-fonts'."
  (interactive)
  (if-let* ((font (seq-find (lambda (f) (member f (font-family-list)))
                            terra/preferred-fonts)))
      (set-frame-font (format "%s %d" font terra/font-size) nil t)
    (warn "None of `terra/preferred-fonts' are available")))

(add-hook 'after-init-hook #'terra/apply-preferred-font)

(use-package doom-themes
  :config
  (load-theme 'doom-dark+ t))

(provide 'terra-core)
;;; terra-core.el ends here
