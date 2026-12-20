;;; alynx-mode-line.el --- Alynx's mode line. -*- lexical-binding: t -*-

;;; Commentary:
;; Just a mode line I want, initially forked from `mood-line`, then removed
;; features I don't use and made styles consistent.

;;; Code:

;; Keys are names for different mode line glyphs, values are strings for that
;; glyph.  Glyphs used by alynx-mode-line include:
;;
;; `:buffer-narrowed`     | Buffer is narrowed.
;; `:buffer-popper`       | Buffer is controlled by `popper-mode`.
;; `:buffer-modified`     | File-backed buffer is modified.
;; `:buffer-read-only`    | File-backed buffer is read-only.
;; `:buffer-none`         | Buffer has nothing special.
;;
;; `:vc-added`            | VC backend reports additions/changes.
;; `:vc-needs-merge`      | VC backend reports required merge.
;; `:vc-needs-update`     | VC backend reports upstream is ahead of local.
;; `:vc-conflict`         | VC backend reports conflict.
;; `:vc-good`             | VC backend has nothing to report.

(defconst alynx-mode-line-glyphs-ascii
  '((:buffer-narrowed . "v")
    (:buffer-popper . ":")
    (:buffer-modified . "o")
    (:buffer-read-only . "#")
    (:buffer-none . " ")

    (:vc-added . "+")
    (:vc-needs-merge . ">")
    (:vc-needs-update . "v")
    (:vc-conflict . "x")
    (:vc-good . ""))
  "Set of ASCII glyphs.")

(defgroup alynx-mode-line nil
  "Configuration of alynx-mode-line."
  :group 'mode-line)

(defgroup alynx-mode-line-faces nil
  "Faces used by alynx-mode-line."
  :group 'alynx-mode-line
  :group 'faces)

(defcustom alynx-mode-line-show-cursor-position t
  "When non-nil, show the cursor position of the current buffer."
  :group 'alynx-mode-line
  :type 'boolean)

(defcustom alynx-mode-line-show-word-count nil
  "When non-nil, show the number of words in text mode.

If a region is active, count the region, otherwise the whole buffer."
  :group 'alynx-mode-line
  :type 'boolean)

(defcustom alynx-mode-line-show-indentation-style t
  "When non-nil, show the indentation style of the current buffer."
  :group 'alynx-mode-line
  :type 'boolean)

(defcustom alynx-mode-line-show-eol-style t
  "When non-nil, show the EOL style of the current buffer."
  :group 'alynx-mode-line
  :type 'boolean)

(defcustom alynx-mode-line-show-encoding t
  "When non-nil, show the encoding format of the current buffer."
  :group 'alynx-mode-line
  :type 'boolean)

(defcustom alynx-mode-line-show-major-mode t
  "When non-nil, show the name of the major mode of the current buffer."
  :group 'alynx-mode-line
  :type 'boolean)

(defcustom alynx-mode-line-show-keybinding-repeat t
  "When non-nil, show the repeat counter of the current keybinding."
  :group 'alynx-mode-line
  :type 'boolean)

(defcustom alynx-mode-line-segment-separator " "
  "Sperator shows before and after segments."
  :group 'alynx-mode-line
  :type 'string)

;; Based on `editorconfig-indentation-alist` and `doom-modeline-indent-alist`.
;; See <https://github.com/editorconfig/editorconfig-emacs/blob/b8043702f3d977db0e030c6c64ee4a810cad5f45/editorconfig.el#L175>.
;; See <https://github.com/seagle0128/doom-modeline/blob/fe9ee5a2a950f9ded10261a05a12adc577ae9e36/doom-modeline-core.el#L284>.
(defcustom alynx-mode-line-mode-indent-offset-alist
  '((apache-mode apache-indent-level)
    (awk-mode c-basic-offset)
    (bpftrace-mode c-basic-offset)
    (c-mode c-basic-offset)
    (c-ts-mode c-ts-mode-indent-offset)
    (c++-mode c-basic-offset)
    (c++-ts-mode c-ts-mode-indent-offset)
    (cmake-mode cmake-tab-width)
    (cmake-ts-mode cmake-ts-mode-indent-offset)
    (coffee-mode coffee-tab-width)
    (cperl-mode cperl-indent-level)
    (crystal-mode crystal-indent-level)
    (csharp-mode c-basic-offset)
    (css-mode css-indent-offset)
    (d-mode c-basic-offset)
    (emacs-lisp-mode lisp-indent-offset)
    (enh-ruby-mode enh-ruby-indent-level)
    (erlang-mode erlang-indent-level)
    (ess-mode ess-indent-offset)
    (f90-mode f90-associate-indent
              f90-continuation-indent
              f90-critical-indent
              f90-do-indent
              f90-if-indent
              f90-program-indent
              f90-type-indent)
    (feature-mode feature-indent-offset
                  feature-indent-level)
    (fsharp-mode fsharp-continuation-offset
                 fsharp-indent-level
                 fsharp-indent-offset)
    (groovy-mode groovy-indent-offset)
    (haskell-mode haskell-indent-spaces
                  haskell-indent-offset
                  haskell-indentation-layout-offset
                  haskell-indentation-left-offset
                  haskell-indentation-starter-offset
                  haskell-indentation-where-post-offset
                  haskell-indentation-where-pre-offset
                  shm-indent-spaces)
    (haxor-mode haxor-tab-width)
    (idl-mode c-basic-offset)
    (jade-mode jade-tab-width)
    (java-mode c-basic-offset)
    (js-mode js-indent-level)
    (js-ts-mode js-indent-level)
    (js-jsx-mode js-indent-level sgml-basic-offset)
    (js2-mode js2-basic-offset)
    (js2-jsx-mode js2-basic-offset sgml-basic-offset)
    (js3-mode js3-indent-level)
    (json-mode js-indent-level)
    (json-ts-mode json-ts-mode-indent-offset)
    (julia-mode julia-indent-offset)
    (kotlin-mode kotlin-tab-width)
    (latex-mode tex-indent-basic)
    (lisp-mode lisp-indent-offset)
    (lisp-interaction-mode lisp-indent-offset)
    (livescript-mode livescript-tab-width)
    (lua-mode lua-indent-level)
    (matlab-mode matlab-indent-level)
    (meson-mode meson-indent-basic)
    (mips-mode mips-tab-width)
    (mustache-mode mustache-basic-offset)
    (nasm-mode nasm-basic-offset)
    (nginx-mode nginx-indent-level)
    (nxml-mode nxml-child-indent)
    (objc-mode c-basic-offset)
    (octave-mode octave-block-offset)
    (perl-mode perl-indent-level)
    (php-mode c-basic-offset)
    (pike-mode c-basic-offset)
    (ps-mode ps-mode-tab)
    (pug-mode pug-tab-width)
    (puppet-mode puppet-indent-level)
    (python-mode python-indent-offset)
    (rjsx-mode js-indent-level sgml-basic-offset)
    (ruby-mode ruby-indent-level)
    (rust-mode rust-indent-offset)
    (rustic-mode rustic-indent-offset)
    (scala-mode scala-indent:step)
    (scss-mode css-indent-offset)
    (sgml-mode sgml-basic-offset)
    (sh-mode sh-basic-offset sh-indentation)
    (slim-mode slim-indent-offset)
    (sml-mode sml-indent-level)
    (tcl-mode tcl-indent-level
              tcl-continued-indent-level)
    (terra-mode terra-indent-level)
    (typescript-mode typescript-indent-level)
    (typescript-ts-base-mode typescript-ts-mode-indent-offset)
    (typescript-ts-mode typescript-ts-mode-indent-offset)
    (verilog-mode verilog-indent-level
                  verilog-indent-level-behavioral
                  verilog-indent-level-declaration
                  verilog-indent-level-module
                  verilog-cexp-indent
                  verilog-case-indent)
    (web-mode web-mode-attr-indent-offset
              web-mode-attr-value-indent-offset
              web-mode-code-indent-offset
              web-mode-css-indent-offset
              web-mode-markup-indent-offset
              web-mode-sql-indent-offset
              web-mode-block-padding
              web-mode-script-padding
              web-mode-style-padding)
    (yaml-mode yaml-indent-offset))
  "Alist that mapping major modes to their indent offset variables.

When multiple variables are specified for a given mode, the offset value will
be retrieved from the first variable that resolves to a value (evaluated in the
order provided)."
  :group 'alynx-mode-line
  :type '(alist :key-type symbol :value-type sexp))

(defface alynx-mode-line-face-buffer-status-none
  '((t (:inherit (cursor) :weight normal)))
  "Face used for no state in buffer status indicator."
  :group 'alynx-mode-line-faces)

(defface alynx-mode-line-face-buffer-status-modified
  '((t (:inherit (error) :weight normal :inverse-video t)))
  "Face used for modified state in buffer status indicator."
  :group 'alynx-mode-line-faces)

(defface alynx-mode-line-face-buffer-status-read-only
  '((t (:inherit (shadow) :weight normal :inverse-video t)))
  "Face used for read only state in buffer status indicator."
  :group 'alynx-mode-line-faces)

(defface alynx-mode-line-face-buffer-name
  '((t (:inherit (mode-line-buffer-id))))
  "Face used for displaying the value of `buffer-name'."
  :group 'alynx-mode-line-faces)

(defface alynx-mode-line-face-major-mode
  '((t (:inherit (mode-line-emphasis))))
  "Face used for the major mode indicator."
  :group 'alynx-mode-line-faces)

(defface alynx-mode-line-face-status-info
  '((t (:inherit (link) :weight normal :underline nil)))
  "Face used for generic status indicators."
  :group 'alynx-mode-line-faces)

(defface alynx-mode-line-face-status-success
  '((t (:inherit (success) :weight normal)))
  "Face used for success status indicators."
  :group 'alynx-mode-line-faces)

(defface alynx-mode-line-face-status-warning
  '((t (:inherit (warning) :weight normal)))
  "Face for warning status indicators."
  :group 'alynx-mode-line-faces)

(defface alynx-mode-line-face-status-error
  '((t (:inherit (error) :weight normal)))
  "Face for error status indicators."
  :group 'alynx-mode-line-faces)

(defun alynx-mode-line--get-glyph (glyph)
  "Return character from selected glyph list for GLYPH."
  (alist-get glyph alynx-mode-line-glyphs-ascii))

(defmacro alynx-mode-line--concat-with-separator (&rest sequences)
  "Concatenate speartor, SEQUENCES and separator and make the result a string."
  `(concat alynx-mode-line-segment-separator
           ,@sequences
           alynx-mode-line-segment-separator))

;; NOTE: Each segments should return the final plain string, that means if you
;; have `%` to parse, you must call `format-mode-line` explicitly inside segment.

(declare-function popper-popup-p "popper" (buf))

(defun alynx-mode-line--segment-buffer-status ()
  "Display an indicator to represent the status of the current buffer."
  (let* ((buffer-file-backed (buffer-file-name (buffer-base-buffer)))
         (narrowed (buffer-narrowed-p))
         (popper (and (bound-and-true-p popper-mode)
                      (popper-popup-p (current-buffer))))
         (modified (and buffer-file-backed (buffer-modified-p)))
         (read-only (and buffer-file-backed buffer-read-only))
         (glyph :buffer-none)
         (face 'alynx-mode-line-face-buffer-status-none))
    ;; Decouple glyph and face by using glyph for extended states and using face
    ;; for basic states, so we still know the basic status of a narrowed buffer.
    ;;
    ;; A small problem is that you could narrow a popper buffer, but why?
    ;;
    ;; It is intended to use different sequences for face and glyph, because
    ;; Emacs allows you to first modifiy a buffer and then make it read only via
    ;; `C-x C-q`, though I think you should not do this, so we need to show both
    ;; of those two states.
    ;;
    ;; We should never lose modified state, so it takes higher priority than read
    ;; only state as basic states.
    (cond
     (narrowed (setq glyph :buffer-narrowed))
     (popper (setq glyph :buffer-popper))
     (read-only (setq glyph :buffer-read-only))
     (modified (setq glyph :buffer-modified))
     (t (setq glyph :buffer-none)))
    (cond
     (modified (setq face 'alynx-mode-line-face-buffer-status-modified))
     (read-only (setq face 'alynx-mode-line-face-buffer-status-read-only))
     (t (setq face 'alynx-mode-line-face-buffer-status-none)))
    ;; Buffer status is 1. special 2. special 3. special.
    (propertize
     (alynx-mode-line--concat-with-separator (alynx-mode-line--get-glyph glyph))
     'face face)))

(defun alynx-mode-line--segment-buffer-name ()
  "Display the name of the current buffer."
  (alynx-mode-line--concat-with-separator
   ;; `format-mode-line` will attach face to `%b` even I forced
   ;; `mode-line-inactive`, so just resolve it earlier and remove properties.
   (propertize (substring-no-properties (format-mode-line "%b"))
               'face 'alynx-mode-line-face-buffer-name)))

(defun alynx-mode-line--segment-cursor-position ()
  "Display the position of the cursor in the current buffer."
  (when alynx-mode-line-show-cursor-position
    (alynx-mode-line--concat-with-separator
     ;; (format-mode-line "%l:%c")
     ;; I don't see any reason of only showing line or column number, but I keep
     ;; compatible with the default mode line.
     (when line-number-mode
       (format-mode-line "%l"))
     (when (and line-number-mode column-number-mode)
       ":")
     (when column-number-mode
       (format-mode-line "%c"))
     ;; Cursor point is a little bit useless and takes too much room.
     ;; (format " %d" (point))
     ;; The correct way to limit `Bottom` to `Bot`, see `mode-line-position`.
     (concat " " (format-mode-line '(-3 "%p")))
     (when (use-region-p)
       (let* ((beg (region-beginning))
              (end (region-end))
              (lines (count-lines beg end))
              (chars (- end beg)))
         (format " %dL %dC" lines chars))))))

(defun alynx-mode-line--segment-word-count ()
  "Display the number of words in the current buffer or region in text mode."
  (when (and alynx-mode-line-show-word-count
             (derived-mode-p 'text-mode))
    (alynx-mode-line--concat-with-separator
     (format "%dW" (if (use-region-p)
                       (count-words (region-beginning) (region-end))
                     (count-words (buffer-end -1) (buffer-end 1)))))))

(defun alynx-mode-line--segment-indentation-style ()
  "Display the indentation style of the current buffer."
  (when alynx-mode-line-show-indentation-style
    (let ((mode-offset (seq-some
                        (lambda (variable)
                          (when (boundp variable)
                            (symbol-value variable)))
                        (cdr (assq major-mode
                                   alynx-mode-line-mode-indent-offset-alist)))))
      (alynx-mode-line--concat-with-separator
       (format "%s %s %d"
               (if indent-tabs-mode "TAB" "SPC")
               (if (null mode-offset) "?" (number-to-string mode-offset))
               tab-width)))))

(defun alynx-mode-line--segment-eol-type ()
  "Display the EOL type for the coding system of the current buffer."
  (when (and alynx-mode-line-show-eol-style buffer-file-coding-system)
    (alynx-mode-line--concat-with-separator
     (pcase (coding-system-eol-type buffer-file-coding-system)
       (0 "LF")
       (1 "CRLF")
       (2 "CR")))))

(defun alynx-mode-line--segment-encoding ()
  "Display the buffer coding system except UTF-8 and ASCII."
  (when (and alynx-mode-line-show-encoding
             buffer-file-coding-system)
    (let ((coding-system (coding-system-plist buffer-file-coding-system)))
      ;; Emacs treats pure ASCII files as `coding-category-undecided`, because
      ;; ASCII is valid UTF-8, it is safe to ignore it.
      (unless (memq (plist-get coding-system :category)
                    '(coding-category-undecided coding-category-utf-8))
        (alynx-mode-line--concat-with-separator
         (upcase (symbol-name (plist-get coding-system :name))))))))

(defun alynx-mode-line--segment-major-mode ()
  "Display the name of the major mode of the current buffer."
  (when alynx-mode-line-show-major-mode
    (alynx-mode-line--concat-with-separator
     ;; Call `format-mode-line` here because we want to process the string by
     ;; ourselves and remove useless properties.
     (propertize (substring-no-properties (format-mode-line mode-name))
                 'face 'alynx-mode-line-face-major-mode))))

(defvar-local alynx-mode-line--vc-text nil)

(defun alynx-mode-line--vc-update-segment (&rest _)
  "Update `alynx-mode-line--vc-text' with the current VCS state."
  (setq alynx-mode-line--vc-text
        (when (and vc-mode
                   buffer-file-name)
          (let* ((backend (vc-backend buffer-file-name))
                 (branch (substring-no-properties vc-mode
                                                  (+ (if (eq backend 'Hg) 2 3)
                                                     2)))
                 (state (vc-state buffer-file-name
                                  (vc-backend buffer-file-name)))
                 (glyph :vc-good)
                 (face nil))
            (cond
             ((memq state '(edited added))
              (setq glyph :vc-added)
              (setq face 'alynx-mode-line-face-status-info))
             ((eq state 'needs-merge)
              (setq glyph :vc-needs-merge)
              (setq face 'alynx-mode-line-face-status-warning))
             ((eq state 'needs-update)
              (setq glyph :vc-needs-update)
              (setq face 'alynx-mode-line-face-status-warning))
             ((memq state '(removed conflict unregistered))
              (setq glyph :vc-conflict)
              (setq face 'alynx-mode-line-face-status-error))
             (t
              (setq glyph :vc-good)
              (setq face nil)))
            (if face
                (propertize
                 (concat branch (alynx-mode-line--get-glyph glyph))
                 'face face)
              branch)))))

(defun alynx-mode-line--segment-vc ()
  "Display version control information."
  (when alynx-mode-line--vc-text
    (alynx-mode-line--concat-with-separator alynx-mode-line--vc-text)))

(defvar-local alynx-mode-line--checker-flycheck-text nil)

;; Declare variables we use from Flycheck.
(defvar flycheck-current-errors)

(declare-function flycheck-count-errors "flycheck" (errors))

(defun alynx-mode-line--checker-flycheck-count ()
  "Return alist with count of all types in `flycheck-current-errors'.

Counts will be returned in an alist as the `cdr' of the following keys:
`'info-count'    | All notes reported by checker.
`'error-count'   | All errors reported by checker.
`'warning-count' | All warnings reported by checker.
`'issues-count'  | All errors and warnings reported by checker.
`'all-count'     | Everything reported by checker."
  (let-alist (flycheck-count-errors flycheck-current-errors)
    (let ((info-count (+ (or .info 0)))
          (error-count (+ (or .error 0)))
          (warning-count (+ (or .warning 0))))
      `((info-count . ,info-count)
        (error-count . ,error-count)
        (warning-count . ,warning-count)
        (issues-count . ,(+ warning-count
                            error-count))
        (all-count . ,(+ info-count
                         warning-count
                         error-count))))))

(defun alynx-mode-line--checker-flycheck-update-segment (&optional status)
  "Update `alynx-mode-line--checker-flycheck-text' with provided STATUS."
  (setq alynx-mode-line--checker-flycheck-text
        (pcase status
          ('finished
           (let-alist (alynx-mode-line--checker-flycheck-count)
             (cond
              ((> .error-count 0)
               (propertize (format "%dE" .all-count)
                           'face 'alynx-mode-line-face-status-error))
              ((> .warning-count 0)
               (propertize (format "%dW" .all-count)
                           'face 'alynx-mode-line-face-status-warning))
              ((> .info-count 0)
               (propertize (format "%dI" .all-count)
                           'face 'alynx-mode-line-face-status-info))
              ((zerop .all-count) nil))))
          ;; ('running "Checking")
          ;; Hide this if not running.
          ;; ('no-checker nil)
          ('errored
           (propertize (concat "Error")
                       'face 'alynx-mode-line-face-status-error))
          ('interrupted "Paused"))))

(defun alynx-mode-line--segment-checker-flycheck ()
  "Display the current status of flycheck."
  (when alynx-mode-line--checker-flycheck-text
    (alynx-mode-line--concat-with-separator
     alynx-mode-line--checker-flycheck-text)))

(defvar-local alynx-mode-line--checker-flymake-text nil)

(declare-function flymake-running-backends "flymake" ())
(declare-function flymake-reporting-backends "flymake" ())
(declare-function flymake-diagnostic-type "flymake" (diag))

(defun alynx-mode-line--checker-flymake-count-report-type (type)
  "Return count of current flymake reports of TYPE."
  (let ((count 0))
    (dolist (d (flymake-diagnostics))
      (when (eq (flymake-diagnostic-type d) type)
        (setq count (+ count 1))))
    count))

(defun alynx-mode-line--checker-flymake-count ()
  "Return alist with count of all current flymake diagnostic reports.

Counts will be returned in an alist as the cdr of the following keys:
`'info-count'    | All notes reported by checker.
`'error-count'   | All errors reported by checker.
`'warning-count' | All warnings reported by checkero.
`'issues-count'  | All errors and warnings reported by checker.
`'all-count'     | Everything reported by checker."
  (let ((info-count (alynx-mode-line--checker-flymake-count-report-type :note))
        (error-count (alynx-mode-line--checker-flymake-count-report-type :error))
        (warning-count (alynx-mode-line--checker-flymake-count-report-type :warning)))
    `((info-count . ,info-count)
      (error-count . ,error-count)
      (warning-count . ,warning-count)
      (issues-count . ,(+ warning-count
                          error-count))
      (all-count . ,(+ info-count
                       warning-count
                       error-count)))))

(defun alynx-mode-line--checker-flymake-update-segment (&rest _)
  "Update `alynx-mode-line--checker-flymake-text' against the state of flymake."
  (setq alynx-mode-line--checker-flymake-text
        (when (and (fboundp 'flymake-is-running)
                   (flymake-is-running))
          (let-alist (alynx-mode-line--checker-flymake-count)
            (cond
             ;; ((seq-difference (flymake-running-backends)
             ;;                  (flymake-reporting-backends))
             ;;  "Checking")
             ((> .error-count 0)
              (propertize (format "%dE" .all-count)
                          'face 'alynx-mode-line-face-status-error))
             ((> .warning-count 0)
              (propertize (format "%dW" .all-count)
                          'face 'alynx-mode-line-face-status-warning))
             ((> .info-count 0)
              (propertize (format "%dI" .all-count)
                          'face 'alynx-mode-line-face-status-info)))))))

(defun alynx-mode-line--segment-checker-flymake ()
  "Display the current status of flymake."
  (when alynx-mode-line--checker-flymake-text
    (alynx-mode-line--concat-with-separator
     alynx-mode-line--checker-flymake-text)))

(defun alynx-mode-line--segment-checker ()
  "Return the correct mode line segment for the first active checker found.

Checkers checked, in order: `flycheck', `flymake'."
  (cond
   ((bound-and-true-p flycheck-mode)
    (alynx-mode-line--segment-checker-flycheck))
   ((bound-and-true-p flymake-mode)
    (alynx-mode-line--segment-checker-flymake))))

(declare-function keycast-format "keycast" (format))

(defun alynx-mode-line--segment-keybinding ()
  "Display keybindings via `keycast-format'."
  (when (bound-and-true-p keycast-invisible-mode)
    ;; Don't use "%k%c%r", because `keycast-format` adds extra padding for "%k".
    (let ((key (keycast-format "%K"))
          (command (keycast-format "%C"))
          (repeat (if alynx-mode-line-show-keybinding-repeat
                      (keycast-format "%r")
                    nil)))
      ;; `propertize` complains about `nil`.
      (when (and key command)
        (alynx-mode-line--concat-with-separator
         (propertize key 'face 'keycast-key)
         (propertize command 'face 'keycast-command)
         repeat)))))

(defun alynx-mode-line--segment-process ()
  "Display the current value of `mode-line-process'."
  ;; Call `format-mode-line` here because we want to detect whether it's empty.
  (let ((process-info (format-mode-line mode-line-process)))
    (unless (string-blank-p process-info)
      (alynx-mode-line--concat-with-separator (string-trim process-info)))))

(defun alynx-mode-line--segment-misc-info ()
  "Display the current value of `mode-line-misc-info'."
  ;; Call `format-mode-line` here because we want to detect whether it's empty.
  (let ((misc-info (format-mode-line mode-line-misc-info)))
    (unless (string-blank-p misc-info)
      (alynx-mode-line--concat-with-separator (string-trim misc-info)))))

;; `eval-expression` uses `eldoc-minibuffer-message` to display function
;; signatures on the mode line, because the minibuffer is occupied by user
;; input. However, `eldoc-minibuffer-message` permanently prepends
;; `eldoc-mode-line-string` to the buffer-local `mode-line-format` of the window
;; above the minibuffer and never removes it, which causes multiple previously
;; visited buffers to display the global `eldoc-mode-line-string` at the same
;; time.
;;
;; To prevent `eldoc-minibuffer-message` from modifying `mode-line-format`, we
;; override it to display the signature via `minibuffer-message`.
(defun alynx-mode-line--eldoc-minibuffer-message (format-string &rest args)
  "Display message specified by FORMAT-STRING and ARGS.

In the minibuffer, display the message at the end of the minibuffer text via
`minibuffer-message' instead of modifying the mode line."
  (if (minibufferp)
      (when (stringp format-string)
        ;; Disable timeout so the signature stays visible while reading.
        (let ((minibuffer-message-timeout nil))
          (apply #'minibuffer-message format-string args)))
    (apply #'message format-string args)))

(defvar alynx-mode-line--original mode-line-format
  "Backup of the original mode line.")

;; Instead of the complex 3th argument of `format-mode-line`, this is a simple
;; way to make mode line of unselected window inactive.
;;
;; If you are really interested in how `format-mode-line` handles faces, see
;; <./alynx/unused.el#L204-L239>.
(defun alynx-mode-line--propertize (formatted-mode-line)
  "Propertize FORMATTED-MODE-LINE with inactive face if not selected."
  ;; NOTE: Don't call `format-mode-line` here, we already called before alignment
  ;; in each segments, otherwise it will parse `%` twice.
  (if (mode-line-window-selected-p)
      formatted-mode-line
    (propertize formatted-mode-line 'face 'mode-line-inactive)))

;; See <https://www.gnu.org/software/emacs/manual/html_node/elisp/Pixel-Specification.html>.
(defun alynx-mode-line--align (left right)
  "Align a mode line with LEFT and RIGHT parts.

The mode line should fit the `window-width' with space between."
  ;; NOTE: Calling `format-mode-line` in each segments before alignment is needed
  ;; because we can only align after knowing the final string length.
  ;;
  ;; We don't need to check selected here, we do it later for the whole line.
  (concat left
          (propertize " "
                      'display `((space :align-to (- (+ right right-fringe
                                                        right-margin
                                                        scroll-bar)
                                                     ,(string-width right)))))
          right))

;; By default, Emacs parses `mode-line-format` implicitly, which is hard to
;; control, because it has a lot of different rules and you never know whether
;; your segments will be parsed twice.
;;
;; For example, if you give a string as `mode-line-format`, Emacs will call
;; `format-mode-line` to parse the string, however, due to alignment, we already
;; called `format-mode-line` in each segments.
;;
;; To prevent this, we explicitly parse each segments, and save them in a symbol,
;; then only give Emacs the symbol as `mode-line-format`. This makes use of
;; another rule that if `mode-line-format` is a symbol for string, Emacs will
;; only display the string instead of parsing it.
(defvar-local alynx-mode-line--formatted nil
  "Formatted mode line.")
;; Preserve faces and properties for `alynx-mode-line--formatted`.
(put 'alynx-mode-line--formatted 'risky-local-variable t)
(defun alynx-mode-line--format ()
  "Update `alynx-mode-line--formatted' and return its symbol."
  (setq alynx-mode-line--formatted
        ;; Buffer status is 1. special 2. special 3. special.
        (concat (alynx-mode-line--segment-buffer-status)
                (alynx-mode-line--propertize
                 (alynx-mode-line--align
                  ;; Left.
                  (concat
                   (alynx-mode-line--segment-buffer-name)
                   (alynx-mode-line--segment-cursor-position))
                  ;; Right.
                  (concat (alynx-mode-line--segment-word-count)
                          (alynx-mode-line--segment-indentation-style)
                          (alynx-mode-line--segment-eol-type)
                          (alynx-mode-line--segment-encoding)
                          (alynx-mode-line--segment-major-mode)
                          (alynx-mode-line--segment-vc)
                          (alynx-mode-line--segment-checker)
                          (alynx-mode-line--segment-keybinding)
                          (alynx-mode-line--segment-process)
                          (alynx-mode-line--segment-misc-info))))))
  ;; HACK: Return the symbol, not the string.
  'alynx-mode-line--formatted)

(defun alynx-mode-line--activate ()
  "Activate alynx-mode-line."

  ;; Add flycheck hooks.
  (add-hook 'flycheck-status-changed-functions
            #'alynx-mode-line--checker-flycheck-update-segment)
  (add-hook 'flycheck-mode-hook
            #'alynx-mode-line--checker-flycheck-update-segment)

  ;; Add flymake hooks.
  (advice-add 'flymake-start :after
              #'alynx-mode-line--checker-flymake-update-segment)
  (advice-add 'flymake--handle-report :after
              #'alynx-mode-line--checker-flymake-update-segment)

  ;; Add VC hooks.
  (add-hook 'find-file-hook #'alynx-mode-line--vc-update-segment)
  (add-hook 'after-save-hook #'alynx-mode-line--vc-update-segment)
  (advice-add 'vc-refresh-state :after #'alynx-mode-line--vc-update-segment)

  (advice-add 'eldoc-minibuffer-message :override
              #'alynx-mode-line--eldoc-minibuffer-message)

  ;; Save previous value of `mode-line-format`, it's a buffer-local variable and
  ;; we only save global value here.
  (setq alynx-mode-line--original (default-value 'mode-line-format))

  ;; NOTE: Keep the outside list, just in case some third-party packages insert
  ;; elements to mode line directly.
  (setq-default mode-line-format '((:eval (alynx-mode-line--format)))))

(defun alynx-mode-line--deactivate ()
  "Deactivate alynx-mode-line."

  ;; Remove flycheck hooks.
  (remove-hook 'flycheck-status-changed-functions
               #'alynx-mode-line--checker-flycheck-update-segment)
  (remove-hook 'flycheck-mode-hook
               #'alynx-mode-line--checker-flycheck-update-segment)

  ;; Remove flymake hooks.
  (advice-remove 'flymake-start
                 #'alynx-mode-line--checker-flymake-update-segment)
  (advice-remove 'flymake--handle-report
                 #'alynx-mode-line--checker-flymake-update-segment)

  ;; Remove VC hooks.
  (remove-hook 'find-file-hook #'alynx-mode-line--vc-update-segment)
  (remove-hook 'after-save-hook #'alynx-mode-line--vc-update-segment)
  (advice-remove 'vc-refresh-state #'alynx-mode-line--vc-update-segment)

  (advice-remove 'eldoc-minibuffer-message
                 #'alynx-mode-line--eldoc-minibuffer-message)

  ;; Restore the original value of `mode-line-format`, we still only handle
  ;; global value.
  (setq-default mode-line-format alynx-mode-line--original))

;;;###autoload
(define-minor-mode alynx-mode-line-mode
  "Toggle alynx-mode-line on or off."
  :group 'alynx-mode-line
  :global t
  :lighter nil
  :init-value nil
  (if alynx-mode-line-mode
      (alynx-mode-line--activate)
    (alynx-mode-line--deactivate)))

(provide 'alynx-mode-line)

;;; alynx-mode-line.el ends here.
