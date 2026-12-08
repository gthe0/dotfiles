;;; terra-editing.el --- Modeless line, prose, and editing helpers -*- lexical-binding: t; -*-
;;; Commentary:
;;; Code:

(defun terra/open-line-below ()
  "Open a line below and indent it."
  (interactive)
  (end-of-line)
  (newline-and-indent))

(defun terra/open-line-above ()
  "Open a line above and indent it."
  (interactive)
  (beginning-of-line)
  (open-line 1)
  (indent-according-to-mode))

(global-set-key (kbd "C-o")        #'terra/open-line-below)
(global-set-key (kbd "C-M-o")      #'terra/open-line-above)
(global-set-key (kbd "S-<return>") #'terra/open-line-below)

(global-set-key (kbd "M-s d")      #'delete-pair)
(global-set-key (kbd "M-z")        #'zap-up-to-char)

(provide 'terra-editing)
;;; terra-editing.el ends here
