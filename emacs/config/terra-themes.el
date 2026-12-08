;;; terra-themes.el --- Theme setup and custom-vars persistence -*- lexical-binding: t; -*-
;;; Commentary:
;;; Code:

(use-package au-themes :demand t)
(use-package doom-themes :demand t)

(defcustom terra/active-theme 'au-aurum-night
  "Preferred theme loaded at startup."
  :type 'symbol
  :group 'convenience)

(defvar terra--last-saved-state nil
  "Last `(THEME . MASK-COLOR)' pair written to `custom-file'.")

(defun terra/sync-flash-mask-to-theme (&optional theme)
  "Sync `terra/active-theme' and `terra/avoid-flash-options' mask-color."
  (when (symbolp theme)
    (setq terra/active-theme theme))
  (when (and (display-graphic-p)
             (boundp 'terra/avoid-flash-options))
    (let ((bg (face-background 'default nil t)))
      (when (and (stringp bg) (not (string= bg "unspecified-bg")))
        (let* ((updated (copy-alist terra/avoid-flash-options))
               (_ (setf (alist-get 'mask-color updated) bg))
               (state (cons terra/active-theme (alist-get 'mask-color updated))))
          (setq terra/avoid-flash-options updated)
          (unless (equal state terra--last-saved-state)
            (setq terra--last-saved-state state)
            (when custom-file
              (customize-save-variable 'terra/avoid-flash-options terra/avoid-flash-options)
              (customize-save-variable 'terra/active-theme terra/active-theme))))))))

(defun terra/load-theme (theme)
  "Disable active themes and load THEME without confirmation."
  (interactive
   (list (intern (completing-read "Load custom theme: "
                                  (mapcar #'symbol-name (custom-available-themes))
                                  nil t))))
  (mapc #'disable-theme custom-enabled-themes)
  (load-theme theme t))

(add-hook 'enable-theme-functions #'terra/sync-flash-mask-to-theme)
(terra/load-theme terra/active-theme)

(provide 'terra-themes)
;;; terra-themes.el ends here
