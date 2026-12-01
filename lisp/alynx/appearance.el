;;; appearance.el --- Alynx's appearance configurations. -*- lexical-binding: t; -*-

;;; Commentary:
;; Appearance-related configurations.

;;; Code:

(require 'alynx/utils)

;; Follow the initial states in `early-init.el`.
(defvar alynx/transparent nil
  "Whether all frames are transparent.")

(defvar alynx/opacity 95
  "Opacity of all frames.")

(defvar alynx/maximized t
  "Whether all frames are maximized.")

(defun toggle-transparent ()
  "Toggle transparent state for all and future frames."
  (interactive)
  (setq alynx/transparent (not alynx/transparent))
  (let ((key (if (featurep 'ns) 'alpha 'alpha-background))
        (value (if alynx/transparent alynx/opacity 100)))
    (modify-all-frames-parameters `((,key . ,value)))))

;; Emacs has a lowest opacity of 10 so we can safely accept `0`.
(defun set-opacity (num)
  "Set opacity to NUM percents."
  (interactive `(,(read-number "Opacity (0-100): " alynx/opacity)))
  (setq alynx/opacity (alynx/clamp num 0 100))
  (setq alynx/transparent nil)
  (toggle-transparent))

(defun toggle-maximized ()
  "Toggle maximized state for all and future frames.
Unlike `toggle-frame-maximized', which only toggles selected frame."
  (interactive)
  (setq alynx/maximized (not alynx/maximized))
  (modify-all-frames-parameters `((fullscreen . ,(if alynx/maximized
                                                     'maximized
                                                   nil)))))

(when (featurep 'ns)
  (defun alynx/sync-ns-appearance (theme)
    "Sync native appearance with THEME."
    (let* ((properties (get theme 'theme-properties))
           (appearance (plist-get properties :background-mode)))
      (when (memq appearance '(light dark))
        (modify-all-frames-parameters `((ns-appearance . ,appearance))))))
  (add-hook 'enable-theme-functions 'alynx/sync-ns-appearance))

(defun set-fill-column-indicator (num)
  "Set `fill-column-indicator' to NUM chars."
  (interactive `(,(read-number "Fill column indicator (chars): " 80)))
  (setq display-fill-column-indicator-column (+ 1 num))
  (set-fill-column num)
  (display-fill-column-indicator-mode 1))

(provide 'alynx/appearance)

;;; appearance.el ends here.
