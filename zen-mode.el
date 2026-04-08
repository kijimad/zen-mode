;;; zen-mode.el --- Zen mode for comfortable reading -*- lexical-binding: t; -*-

(require 'visual-fill-column)

(defgroup zen nil
  "Zen mode."
  :group 'convenience)

(defcustom zen-mode-text-scale-increase 3
  "Text scale increase level for zen mode."
  :type 'integer
  :group 'zen)

(defcustom zen-mode-body-width 50
  "Body width for centering in zen mode."
  :type 'integer
  :group 'zen)

(define-minor-mode zen-mode
  "Minor mode for comfortable code reading.
Increases text size and centers the buffer content."
  :lighter " Zen"
  :group 'zen
  (if zen-mode
      (zen-mode--enable)
    (zen-mode--disable)))

(defun zen-mode--enable ()
  "Enable zen mode."
  (setq-local truncate-lines nil)
  (setq-local visual-fill-column-width zen-mode-body-width)
  (setq-local visual-fill-column-center-text t)
  (setq-local visual-fill-column-adjust-for-text-scale nil)
  (text-scale-increase zen-mode-text-scale-increase)
  (visual-line-mode 1)
  (visual-fill-column-mode 1)
  (visual-fill-column-adjust))

(defun zen-mode--disable ()
  "Disable zen mode."
  (visual-fill-column-mode -1)
  (visual-line-mode -1)
  (text-scale-increase 0)
  (kill-local-variable 'truncate-lines)
  (kill-local-variable 'visual-fill-column-width)
  (kill-local-variable 'visual-fill-column-center-text)
  (kill-local-variable 'visual-fill-column-adjust-for-text-scale))

(define-globalized-minor-mode global-zen-mode
  zen-mode
  (lambda () (zen-mode 1)))

(provide 'zen-mode)
;;; zen-mode.el ends here
