;; -*- lexical-binding: t; -*-
(use-package magit
  :config
  ;; highlight word-level changes inside every hunk, not just the current one
  (setq magit-diff-refine-hunk 'all)
  ;; highlight word-level changes inside current hunk
  ;; (setq magit-diff-refine-hunk t)
  ;; soft-wrap long lines in diff and status buffers
  (add-hook 'magit-diff-mode-hook #'visual-line-mode)
  (add-hook 'magit-status-mode-hook #'visual-line-mode)
  (add-hook 'magit-log-mode-hook #'visual-line-mode))
