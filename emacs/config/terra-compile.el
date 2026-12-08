;;; terra-compile.el --- Modeless line, prose, and editing helpers -*- lexical-binding: t; -*-
;;; Commentary:
;;; Code:

(require 'compile)

;; Emacs's compile-mode is the primary command runner for this configuration.
;; On Windows this works with cmd.exe and therefore does not require grep/find.
(setq compilation-scroll-output 'first-error
      compilation-always-kill t
      compilation-ask-about-save nil)

(defun terra/compile-search-findstr ()
  "Run a Windows FINDSTR search through compile-mode.
The default searches the current directory recursively."
  (interactive)
  (let ((query (read-string "findstr search: ")))
    (when (string-empty-p query)
      (user-error "Empty search string"))
    (compile
     (format "findstr /SNIR \"%s\" *.*"
             (replace-regexp-in-string "\"" "\"\"" query)))))

(defun terra/compile-custom-command ()
  "Prompt for any command and run it through compile-mode."
  (interactive)
  (let ((command (read-shell-command
                  "Compile/run command: "
                  (or compile-command ""))))
    (setq compile-command command)
    (compile command)))

(global-set-key (kbd "C-c s") #'terra/compile-search-findstr)
(global-set-key (kbd "C-c C-c") #'terra/compile-custom-command)

(provide 'terra-compile)
;;; terra-compile.el ends here
