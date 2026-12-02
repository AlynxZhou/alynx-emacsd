;;; early-init.el --- Alynx's early-init configurations. -*- lexical-binding: t; -*-

;;; Commentary:
;; This file will execuate before GUI start, only put configurations that really
;; need to be done before GUI here.

;;; Code:

;; Initial memory tweaks, put here to reduce garbage collections during startup.

;; Make startup faster by reducing the frequency of garbage collections.
;;
;; The default is 800 KB which is too small. Measured in bytes.
;;
;; See <http://blog.lujun9972.win/emacs-document/blog/2019/03/15/%E9%99%8D%E4%BD%8Eemacs%E5%90%AF%E5%8A%A8%E6%97%B6%E9%97%B4%E7%9A%84%E9%AB%98%E7%BA%A7%E6%8A%80%E6%9C%AF/index.html>.
;;
;; Also good for `lsp-mode`.
;;
;; See <https://emacs-lsp.github.io/lsp-mode/page/performance/#adjust-gc-cons-threshold>.
(setq gc-cons-threshold (* 128 1024 1024))
;; See <https://emacs-lsp.github.io/lsp-mode/page/performance/#increase-the-amount-of-data-which-emacs-reads-from-the-process>.
(setq read-process-output-max (* 2 1024 1024))
;; Maybe not good for `lsp-mode`.
;;
;; Make GC pauses faster by decreasing the threshold after loading packages.
;;
;; 16 MB is the default value of Doom Emacs.
(add-hook 'emacs-startup-hook (lambda ()
                                (setq gc-cons-threshold (* 16 1024 1024))))

;; Initial GUI states, put here to prevent it flash color or shape.

;; Set colors before window showing up to avoid white screen flash, those values
;; match One Dark theme. Should keep this updated with current theme.
;;
;; Should only be used if `(display-graphic-p)` is `t`, but I am not sure why it
;; does not work with that. Anyway, currently it works fine on both GUI and TUI.
;;
;; See <https://github.com/radian-software/radian/blob/develop/emacs/early-init.el#L16-L23>.
;;
;; It seems that `display-graphic-p` has some bugs.
;;
;; Should not be used with daemon, because there is no frame while daemon is
;; launching, and setting dark variant color here will mess new frames up if
;; light theme is toggled for daemon.
(unless (daemonp)
  (set-face-attribute 'default nil
                      :family "Monaco"
                      :height 140
                      :foreground "#ABB2BF"
                      :background "#282C34"))
;; Hide default mode line until custom mode line is loaded, because the default
;; style is ugly and it's useless during startup.
(setq-default mode-line-format nil)
;; Change titlebar label.
;;
;; I mostly run Emacs GUI locally, `system-name` is really useless.
(setq frame-title-format "%b - GNU Emacs")
;; Start every frame maximized.
;;
;; See <https://emacsredux.com/blog/2020/12/04/maximize-the-emacs-frame-on-startup/>.
;;
;; Well, `maximized` does not work well with `emacsclient` under PGTK. (It's in
;; maximized mode, but size is incorrect.) There should be something wrong on
;; handling `(select-frame-set-input-focus (window-frame))`, a workaround is set
;; `server-raise-frame` to `nil` to prevent this function call.
;;
;; See <https://debbugs.gnu.org/cgi/bugreport.cgi?bug=61710>.
(modify-all-frames-parameters '((fullscreen . maximized)
                                ;; Initial size when unmaximized. Extra columns
                                ;; and lines are required for things like gutter,
                                ;; header line, mode line and minibuffer, etc.
                                (width . 88)
                                (height . 36)
                                ;; NOTE: `alpha-background` does not work with
                                ;; fullscreen.
                                (alpha-background . 100)
                                (menu-bar-lines . 0)
                                (tool-bar-lines . 0)
                                (internal-border-width . 0)
                                (child-frame-border-width . nil)
                                (vertical-scroll-bars . nil)
                                (horizontal-scroll-bars . nil)))
(when (featurep 'ns)
  ;; Just hide icon because it looks ugly.
  (setq ns-use-proxy-icon nil)
  (modify-all-frames-parameters '((ns-transparent-titlebar . t)
                                  (ns-appearance . dark)
                                  ;; NS does not support `alpha-background`.
                                  (alpha . 100)))
  ;; HACK: `(fullscreen . maximized)` should have no effects on child frames,
  ;; which is the behavior on Linux + PGTK, but on macOS + NS, it also affects
  ;; child frames, which makes ACM popups incomplete, so this is a workaround.
  (advice-add 'make-frame :filter-args
              (lambda (args)
                (when (alist-get 'parent-frame (car args))
                  (push '(fullscreen . nil) (car args)))
                args)))

;; Do not resize the frame at this early stage.
(setq frame-inhibit-implied-resize t)
;; Resize frame in pixels, not chars (which is not supported in Wayland). Put
;; it here to make sure the initial maximized frame will fill the screen.
(setq frame-resize-pixelwise t)

;; Initial package settings, put here because package manager are called before
;; `init.el`.
;;
;; See <https://www.masteringemacs.org/article/whats-new-in-emacs-27-1#startup-changes-in-emacs-27.1>.

;; Since Emacs 27, `package-activate-all` is called automatically before
;; `init.el` is loaded, but after `early-init.el`. I prefer to call it
;; explicitly, and prevent this behavior here before the automatically calling.
(setq package-enable-at-startup nil)

;;; early-init.el ends here.
