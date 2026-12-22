;;; tweaks.el --- Alynx's tweaks configurations. -*- lexical-binding: t; -*-

;;; Commentary:
;; Tweaks belong to no package and should be done during initialization.

;;; Code:

(require 'alynx/utils)

;; Show loading details after startup.
(add-hook 'emacs-startup-hook
          (lambda ()
            (let ((packages-activated (length package-activated-list)))
              (message
               "Emacs is ready with %s, called %s and took %s."
               (format "%d activated %s"
                       packages-activated
                       (if (> packages-activated 1) "packages" "package"))
               (format "%d garbage %s"
                       gcs-done
                       (if (> gcs-done 1) "collections" "collection"))
               (emacs-init-time "%.2fs")))))

;; Ensure a GUI frame after restarting Emacs daemon in a GUI frame.
;;
;; FIXME: Does not work if Emacs daemon is not started via shell (like shortcut).
(advice-add 'restart-emacs :before
            (lambda (&rest _)
              (when (and (daemonp) (display-graphic-p))
                (let* ((socket (expand-file-name server-name server-socket-dir))
                       ;; On Linux, display is required.
                       (display (frame-parameter nil 'display))
                       (base-command "emacsclient --create-frame --no-wait")
                       (full-command (if display
                                         (format "%s --display=%s"
                                                 base-command
                                                 (shell-quote-argument display))
                                       base-command)))
                  (call-process "nohup" nil 0 nil "bash" "-c"
                                (format "
# Only for debug.
# exec >/tmp/emacs-restart-log.txt 2>&1
# set -x
# Wait for old daemon to stop.
for i in {1..30}; do
	[[ ! -S %s ]] && break
	sleep 0.1
done
# Wait for new daemon to start.
for i in {1..30}; do
	[[ -S %s ]] && %s && break
	sleep 0.5
done
"
                                        (shell-quote-argument socket)
                                        (shell-quote-argument socket)
                                        full-command))))))

(defun alynx/focus-frame-macos (&optional frame)
  "Focus FRAME on macOS."
  (let ((target-frame (or frame (selected-frame))))
    (when (and (alynx/macosp)
               (display-graphic-p target-frame))
      (select-frame-set-input-focus target-frame)
      (when (fboundp 'do-applescript)
        (do-applescript "tell application \"Emacs\" to activate")))))
(when (alynx/macosp)
  ;; Focus on creating new frame.
  (add-hook 'after-make-frame-functions 'alynx/focus-frame-macos)
  ;; Focus on opening file in existing frame.
  (add-hook 'server-switch-hook 'alynx/focus-frame-macos)
  ;; Focus on new Emacs instance.
  (add-hook 'window-setup-hook 'alynx/focus-frame-macos))

(if (alynx/macosp)
    (add-to-list 'load-path "/opt/homebrew/share/emacs/site-lisp/")
  (add-to-list 'load-path "/usr/share/emacs/site-lisp/"))
;; Non-ELPA packages.
(add-to-list 'load-path (locate-user-emacs-file "site-lisp/"))

;; Create local dir to redirect package-generated files.
;;
;; It's better not to move `eln-cache` and `elpa` into local dir, `eln-cache` is
;; defined in `native-comp-eln-load-path`, which is a list contains user one and
;; system one, I am even not sure whether this is used to save compiled cache,
;; maybe it's only used to load. `elpa` is defined in `package-user-dir`, I
;; don't want to modify it, either.
;;
;; The last non-nil argument makes `make-directory` silience if dir exists.
(make-directory (locate-user-emacs-file ".local/") t)
;; Cache dir which contains package caches that you can safely remove it.
(make-directory (locate-user-emacs-file ".local/cache/") t)
;; Backup dir which contains backup files and auto save lists.
(make-directory (locate-user-emacs-file ".local/backup/") t)

;; `make-variable-buffer-local` must be called at toplevel.
;;
;; In order to set it per-project in `.dir-locals.el`.
(make-variable-buffer-local 'compile-command)

;; On macOS we set PATH in shell profile, so if we are not starting Emacs from
;; shell (for example from launchpad), it cannot get PATH correctly, but we need
;; it to load `lsp-bridge`.
(when (alynx/macosp)
  (add-to-list 'exec-path (expand-file-name "~/bin"))
  (add-to-list 'exec-path (expand-file-name "/opt/homebrew/bin"))
  (setenv "PATH" (format "%s:%s:%s"
                         (expand-file-name "/opt/homebrew/bin")
                         (expand-file-name "~/bin")
                         (getenv "PATH"))))

(provide 'alynx/tweaks)

;;; tweaks.el ends here.
