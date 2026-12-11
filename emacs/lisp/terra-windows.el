;;; terra-windows.el --- Predictable auxiliary windows -*- lexical-binding: t; -*-
;;; Commentary:
;;; Code:

(winner-mode t)

;; Auxiliary buffers should not randomly steal the source window.
(setq display-buffer-alist
      '(("\\*\\(Warnings\\|Compile-Log\\|Flymake diagnostics\\|grep\\|Occur\\)\\*"
         (display-buffer-reuse-window display-buffer-in-side-window)
         (side . bottom)
         (slot . 0)
         (window-height . 0.25))
        ("\\*\\(compilation\\|Async Shell Command\\)\\*"
         (display-buffer-reuse-window display-buffer-in-side-window)
         (side . bottom)
         (slot . 1)
         (window-height . 0.25))
        ("\\*\\(EGLOT\\|eldoc\\).*"
         (display-buffer-reuse-window display-buffer-in-side-window)
         (side . bottom)
         (slot . 2)
         (window-height . 0.20))
        ("\\*eshell\\*"
         (display-buffer-reuse-window display-buffer-in-side-window)
         (side . bottom)
         (slot . 3)
         (window-height . 0.30))
        ("\\*Help\\*"
         (display-buffer-reuse-window display-buffer-pop-up-window)
         (inhibit-same-window . t)
         (window-height . 0.35))
        ("\\*Messages\\*"
         (display-buffer-reuse-window display-buffer-in-side-window)
         (side . bottom)
         (slot . 4)
         (window-height . 0.20))))

(defun terra/quit-auxiliary-window ()
  "Quit the current auxiliary window."
  (interactive)
  (quit-window t))

(defun terra/toggle-delete-other-windows ()
  "Delete other windows, or restore previous window layout with 'winner-undo."
  (interactive)
  (if (and winner-mode (equal (selected-window) (next-window)))
      (winner-undo)
    (delete-other-windows)))

(defun terra/switch-to-other-window (buffer _status)
  "Select the window displaying BUFFER after compilation finishes."
  (when-let* ((win (get-buffer-window buffer)))
    (select-window win)))

(add-hook 'compilation-finish-functions #'terra/switch-to-other-window)

(global-set-key (kbd "C-c w q") #'terra/quit-auxiliary-window)
(global-set-key (kbd "C-x 1")   #'terra/toggle-delete-other-windows)

(provide 'terra-windows)
;;; terra-windows.el ends here
