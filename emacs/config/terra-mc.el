;;; terra-mc.el --- Multiple-Cursors -*- lexical-binding: t; -*-
;;; Commentary:
;;; Code:
(use-package multiple-cursors
  :bind (;; Mark matching occurrences / lines
         ("C-<" . mc/mark-previous-like-this)
         ("C->" . mc/mark-next-like-this)
         ("C-c m a" . mc/mark-all-like-this)
         ("C-c m l" . mc/edit-lines)
         ("C-c m e" . mc/edit-ends-of-lines)
         ("C-c m s" . mc/mark-sgml-tag-pair)
         ;; Skip or unmark current match while stepping
         ("C-c m S" . mc/skip-to-next-like-this)
         ("C-c m U" . mc/unmark-next-like-this))
  :config
  (setq mc/insert-numbers-default 1))

(provide 'terra-mc)
;;; terra-mc.el ends here
