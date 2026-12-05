;; -*- lexical-binding: t; -*-

;; Jump only to Flymake errors (skip warnings and notes)
(defun my/flymake-next-error-only ()
  "Go to the next Flymake diagnostic of type error."
  (interactive)
  (flymake-goto-next-error 1 '(:error) t))

(defun my/flymake-prev-error-only ()
  "Go to the previous Flymake diagnostic of type error."
  (interactive)
  (flymake-goto-prev-error 1 '(:error) t))

(with-eval-after-load 'flymake
  (define-key flymake-mode-map (kbd "M-n") #'my/flymake-next-error-only)
  (define-key flymake-mode-map (kbd "M-p") #'my/flymake-prev-error-only))
