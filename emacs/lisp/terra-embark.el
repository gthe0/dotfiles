;;; terra-embark.el --- Modeless line, prose, and editing helpers -*- lexical-binding: t; -*-
;;; Commentary:
;;; Code:

(use-package embark
  :bind (("C-."   . embark-act)
         ("C-;"   . embark-dwim)
         ("C-h B" . embark-bindings))
  :init
  ;; Use Vertico/completing-read for Embark's prompter instead of a grid buffer
  (setq prefix-help-command #'embark-prefix-help-command)

  ;; Show the Embark target type in the echo area / modeline cleanly
  (setq embark-mixed-indicator-both nil
        embark-mixed-indicator-delay 0.5)

  :config
  ;; Hide the Embark live/collect indicator buffer from window switching
  ;; if you use side windows in cfg-windows.el
  (add-to-list 'display-buffer-alist
               '("\\`\\*Embark Collect \\(Live\\|Completions\\)\\*"
                 nil
                 (window-parameters (mode-line-format . none)))))

(use-package embark-consult
  :after (embark consult)
  :hook
  (embark-collect-mode . consult-preview-at-point-mode))

(provide 'terra-embark)
;;; terra-embark.el ends here

