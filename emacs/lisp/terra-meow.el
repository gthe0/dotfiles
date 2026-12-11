;;; terra-meow.el --- Modal editing without visual hint clutter -*- lexical-binding: t; -*-
;;; Code:

(use-package meow
  :config
  ;; Disable the distracting [1...9] avy-like popup numbers on movement
  (setq meow-expand-hint-counts nil
        meow-use-clipboard t
        meow-cheatsheet-layout meow-cheatsheet-layout-qwerty)

  ;; Clean structural & directional navigation (replaces C-M-{f,b,p,n,u,d})
  (meow-motion-overwrite-define-key
   '("j" . meow-next)
   '("k" . meow-prev)
   '("<escape>" . ignore))

  (meow-leader-define-key
   ;; Quick access to common commands via SPC
   '("f" . find-file)
   '("b" . consult-buffer)
   '("s" . consult-ripgrep)
   '("i" . consult-imenu)
   '("d" . terra/show-diagnostic-at-point)
   '("r" . eglot-rename)
   '("w" . save-buffer)
   '("1" . meow-digit-argument)
   '("2" . meow-digit-argument)
   '("3" . meow-digit-argument)
   '("4" . meow-digit-argument)
   '("5" . meow-digit-argument)
   '("6" . meow-digit-argument)
   '("7" . meow-digit-argument)
   '("8" . meow-digit-argument)
   '("9" . meow-digit-argument)
   '("0" . meow-digit-argument)
   '("/" . meow-keypad-describe-key)
   '("?" . meow-cheatsheet))

  (meow-normal-define-key
   ;; Numeric prefix arguments without Ctrl/Meta
   '("0" . meow-expand-0)
   '("1" . meow-expand-1)
   '("2" . meow-expand-2)
   '("3" . meow-expand-3)
   '("4" . meow-expand-4)
   '("5" . meow-expand-5)
   '("6" . meow-expand-6)
   '("7" . meow-expand-7)
   '("8" . meow-expand-8)
   '("9" . meow-expand-9)
   '("-" . negative-argument)

   ;; Basic movement (automatically extends selection where appropriate)
   '("h" . meow-left)
   '("H" . meow-left-expand)
   '("j" . meow-next)
   '("J" . meow-next-expand)
   '("k" . meow-prev)
   '("K" . meow-prev-expand)
   '("l" . meow-right)
   '("L" . meow-right-expand)

   ;; Word / symbol / line selection
   '("w" . meow-mark-word)
   '("W" . meow-mark-symbol)
   '("e" . meow-next-word)
   '("E" . meow-next-symbol)
   '("b" . meow-back-word)
   '("B" . meow-back-symbol)
   '("x" . meow-line)
   '("X" . meow-goto-line)

   ;; S-expression & structural navigation (replaces C-M-{f,b,u,d})
   '("[" . backward-up-list)      ; replaces C-M-u
   '("]" . down-list)             ; replaces C-M-d
   '("{" . backward-sexp)         ; replaces C-M-b
   '("}" . forward-sexp)          ; replaces C-M-f
   '("," . meow-inner-of-thing)   ; select inside (), {}, [], string, defun
   '("." . meow-bounds-of-thing)  ; select whole (), {}, [], string, defun
   '("<" . meow-beginning-of-thing)
   '(">" . meow-end-of-thing)

   ;; Editing actions on current selection
   '("i" . meow-insert)
   '("I" . meow-open-above)
   '("a" . meow-append)
   '("A" . meow-open-below)
   '("c" . meow-change)
   '("d" . meow-kill)
   '("D" . meow-backward-delete)
   '("y" . meow-save)
   '("p" . meow-yank)
   '("P" . meow-yank-pop)
   '("u" . meow-undo)
   '("U" . meow-undo-in-selection)
   '("r" . meow-replace)
   '("R" . meow-swap-grab)
   '("s" . meow-block)
   '("S" . meow-to-block)
   '("t" . meow-till)
   '("f" . meow-find)
   '("v" . meow-visit)
   '("g" . meow-cancel-selection)
   '("G" . meow-grab)
   '("m" . meow-join)
   '("n" . meow-search)
   '("o" . meow-open-below)
   '("O" . meow-open-above)
   '(";" . meow-reverse)
   '("/" . meow-visit)
   '("'" . repeat)
   '("<escape>" . ignore))

  (meow-global-mode 1))

(provide 'terra-meow)
;;; terra-meow.el ends here
