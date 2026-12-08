;;; terra-shell.el --- Eshell and Windows command helpers -*- lexical-binding: t; -*-
;;; Commentary:
;;; Code:

;; Eshell is available as the native terminal alternative.
(global-set-key (kbd "C-c t") #'eshell)

;; In Eshell, `q` should not unexpectedly kill Emacs; use C-c C-q to leave.
(with-eval-after-load 'eshell
  (add-hook 'eshell-mode-hook
            (lambda ()
              (local-set-key (kbd "C-c C-q") #'eshell/exit))))

(provide 'terra-shell)
;;; terra-shell.el ends here
