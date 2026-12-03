;;; packages-misc.el --- Alynx's misc packages configurations. -*- lexical-binding: t; -*-

;;; Commentary:
;; Misc package-specific configurations.

;;; Code:

(require 'alynx/utils)

;; I hardly try.
;; (use-package try
;;   :ensure t
;;   :disabled t
;;   :defer 1)

;; If you want to use self-host LLMs with Ollama, see `unused.el`.
;; (use-package gptel
;;   :ensure t
;;   :disabled t
;;   :defer 1
;;   :custom
;;   (gptel-backend (gptel-make-deepseek "DeepSeek"
;;                    :stream t
;;                    :key 'gptel-api-key-from-auth-source
;;                    :models '(deepseek-flash))))

;; It turns out I never use Emacs for email.
;; (use-package mu4e
;;   :load-path (lambda ()
;;                (if (alynx/macosp)
;;                    "/opt/homebrew/share/emacs/site-lisp/mu/mu4e"
;;                  "/usr/share/emacs/site-lisp/mu4e"))
;;   :disabled t
;;   :defer 1
;;   :custom
;;   (mail-user-agent 'mu4e)
;;   (mu4e-maildir "~/Mail/gmail")
;;   (mu4e-get-mail-command "mbsync -a")
;;   (mu4e-index-lazy-check t)
;;   (mu4e-update-interval 300)
;;   (mu4e-compose-reply-to-address "alynx.zhou@gmail.com")
;;   (mu4e-sent-folder "/[Gmail]/Sent Mail")
;;   (mu4e-drafts-folder "/[Gmail]/Drafts")
;;   (mu4e-trash-folder  "/[Gmail]/Trash")
;;   (mu4e-refile-folder "/[Gmail]/All Mail")
;;   (mu4e-compose-format-flowed nil)
;;   (mu4e-use-fancy-chars t)
;;   (user-mail-address "alynx.zhou@gmail.com")
;;   (user-full-name "Alynx Zhou"))

(provide 'alynx/packages-misc)

;;; packages-misc.el ends here.
