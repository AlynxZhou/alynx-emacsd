;;; alynx-one-themes.el --- Alynx's One Dark / Light themes. -*- lexical-binding: t -*-

;;; Commentary:
;; Alynx's One Dark / Light themes, based on
;; <https://github.com/jonathanchu/atom-one-dark-theme/> and
;; <https://github.com/jonathanchu/atom-one-light-theme/>, tweaked and removed
;; things I never use.
;;
;; To remind me what I did:
;;   - Removed terminal colors, I use Emacs as a GUI app or with 256 color
;;     terminal.
;;   - Removed helm/ivy colors, I use Vertico now.
;;   - Removed many packages that I don't use.
;;   - Removed prefix of colors, we use them in `let`.
;;
;; Ideas on choosing color:
;;   - Don't set background color unless necessary, it could be noisy while
;;     reading codes.

;;; Code:

(defun alynx-one--set-faces (theme colors)
  "Set faces of THEME using COLORS."
  (let ((accent (plist-get colors :accent))
        (fg (plist-get colors :fg))
        (bg (plist-get colors :bg))
        (bg-hl (plist-get colors :bg-hl))
        (overlay-bg (plist-get colors :overlay-bg))
        (selection (plist-get colors :selection))
        (result-marker (plist-get colors :result-marker))
        (ui-fg (plist-get colors :ui-fg))
        (ui-subtle (plist-get colors :ui-subtle))
        (border (plist-get colors :border))
        (gutter (plist-get colors :gutter))
        (guide (plist-get colors :guide))
        (insert (plist-get colors :insert))
        (change (plist-get colors :change))
        (delete (plist-get colors :delete))
        (info (plist-get colors :info))
        (success (plist-get colors :success))
        (warning (plist-get colors :warning))
        (error (plist-get colors :error))
        (mono (plist-get colors :mono))
        (cyan (plist-get colors :cyan))
        (blue (plist-get colors :blue))
        (purple (plist-get colors :purple))
        (green (plist-get colors :green))
        (red (plist-get colors :red))
        (orange (plist-get colors :orange))
        (yellow (plist-get colors :yellow))
        (black (plist-get colors :black))
        (white (plist-get colors :white))
        (black-bright (plist-get colors :black-bright))
        (red-bright (plist-get colors :red-bright))
        (green-bright (plist-get colors :green-bright))
        (yellow-bright (plist-get colors :yellow-bright))
        (blue-bright (plist-get colors :blue-bright))
        (purple-bright (plist-get colors :purple-bright))
        (cyan-bright (plist-get colors :cyan-bright))
        (white-bright (plist-get colors :white-bright)))

    (custom-theme-set-faces
     theme

     ;; Well, actually Atom has UI and syntax colors. But in Emacs we don't have
     ;; so much UI. So mostly we use `syntax-bg`.
     ;;
     ;; To achieve transparent background in TUI, use `"unspecified-bg"` as
     ;; background for `default` face like this. You may also tweak `hl-line`
     ;; background to keep consistent.
     ;;
     ;; `(default ((((type tty)) (:foreground ,fg :background "unspecified-bg"))
     ;;            (t (:foreground ,fg :background ,bg))))
     ;; `(hl-line ((((type tty)) (:background unspecified :extend t))
     ;;            (t (:background ,bg-hl :extend t))))
     ;;
     ;; However, this hurts readability of some colors, so it is recommended to
     ;; tweak your terminal's cell opacity instead.
     `(default ((t (:foreground ,fg :background ,bg))))
     `(shadow ((t (:foreground ,ui-subtle))))
     `(success ((t (:foreground ,success))))
     `(warning ((t (:foreground ,warning))))
     `(error ((t (:foreground ,error :weight bold))))
     `(link ((t (:foreground ,blue :underline t :weight bold))))
     `(link-visited ((t (:foreground ,blue :underline t :weight normal))))
     `(cursor ((t (:foreground ,bg :background ,accent))))
     ;; `gutter` is good for it.
     `(fringe ((t (:foreground ,gutter :background unspecified))))
     ;; Don't set `:distant-foreground` for `region`, it adds this to indent
     ;; guides and fill column indicator, cover this for fill column indicator
     ;; works, but not for indent guides. It's just hard to know when Emacs
     ;; decides to use `:distant-foreground`.
     `(region ((t (:background ,selection :extend t))))
     ;; Highlighted current line in buffer.
     `(hl-line ((t (:background ,bg-hl :extend t))))
     ;; Highlighted current line in minibuffer, because there is no cursor in
     ;; minibuffer candidate list, we need this to be lighter than `hl-line`, and
     ;; it is sefe to use `selection` because there won't be region in list.
     `(highlight ((t (:background ,selection))))
     ;; For mode line and header line, use UI colors, so they are different from
     ;; editing area.
     `(header-line ((t (:background ,overlay-bg))))
     `(vertical-border ((t (:background ,border :foreground ,border))))
     `(secondary-selection ((t (:background ,result-marker :extend t))))
     `(minibuffer-prompt ((t (:foreground ,ui-fg))))
     `(tooltip ((t (:inherit (variable-pitch) :foreground ,fg :background ,overlay-bg))))

     ;; Syntax faces aligned with Atom One.
     `(font-lock-builtin-face ((t (:foreground ,cyan))))
     `(font-lock-comment-face ((t (:inherit (shadow) :slant italic))))
     `(font-lock-comment-delimiter-face ((t (:inherit (font-lock-comment-face)))))
     `(font-lock-function-name-face ((t (:foreground ,blue))))
     `(font-lock-keyword-face ((t (:foreground ,purple))))
     `(font-lock-preprocessor-face ((t (:foreground ,mono))))
     `(font-lock-string-face ((t (:foreground ,green))))
     `(font-lock-doc-face ((t (:inherit (font-lock-string-face)))))
     `(font-lock-type-face ((t (:foreground ,yellow))))
     `(font-lock-constant-face ((t (:foreground ,orange))))
     `(font-lock-number-face ((t (:inherit (font-lock-constant-face)))))
     `(font-lock-escape-face ((t (:foreground ,cyan))))
     `(font-lock-variable-name-face ((t (:foreground ,red))))
     `(font-lock-warning-face ((t (:inherit (warning) :bold t))))
     `(font-lock-negation-char-face ((t (:foreground ,cyan :bold t))))
     ;; My custom faces to highlight elements in comments.
     `(font-lock-comment-link-face ((t (:inherit (font-lock-comment-face) :foreground ,cyan :underline t))))
     `(font-lock-comment-code-face ((t (:inherit (font-lock-comment-face) :foreground ,cyan))))

     ;; Outline.
     ;; By default `outline-4` inherits `font-lock-comment-face`, which makes
     ;; level 4 headings look like italic muted comments.
     `(outline-4 ((t (:inherit (font-lock-builtin-face)))))

     ;; Mode line.
     `(mode-line ((t (:background ,overlay-bg :foreground ,ui-fg :box (:color ,border :line-width (-1 . -1))))))
     `(mode-line-buffer-id ((t (:weight bold))))
     `(mode-line-emphasis ((t (:weight bold))))
     `(mode-line-inactive ((t (:inherit (shadow) :background ,border :box (:color ,border :line-width (-1 . -1))))))

     ;; Window divider.
     `(window-divider ((t (:foreground ,border))))
     `(window-divider-first-pixel ((t (:inherit (window-divider)))))
     `(window-divider-last-pixel ((t (:inherit (window-divider)))))

     ;; Flyspell.
     `(flyspell-duplicate ((t (:underline (:color ,warning)))))
     `(flyspell-incorrect ((t (:underline (:color ,error)))))

     ;; Flymake.
     `(flymake-error ((t (:underline (:color ,error)))))
     `(flymake-warning ((t (:underline (:color ,warning)))))
     `(flymake-note ((t (:underline (:color ,info)))))

     ;; Flycheck.
     `(flycheck-error ((t (:underline (:color ,error)))))
     `(flycheck-warning ((t (:underline (:color ,warning)))))
     `(flycheck-info ((t (:underline (:color ,info)))))

     ;; Keycast.
     `(keycast-key ((t (:inherit (mode-line-emphasis) :foreground ,cyan))))
     `(keycast-command ((t nil)))

     ;; `lsp-bridge`.
     `(lsp-bridge-diagnostics-error-face ((t (:underline (:color ,error)))))
     `(lsp-bridge-diagnostics-warning-face ((t (:underline (:color ,warning)))))
     `(lsp-bridge-diagnostics-info-face ((t (:underline (:color ,info)))))
     `(lsp-bridge-diagnostics-hint-face ((t (:underline (:color ,mono)))))
     ;; `acm-mode` always generates colors by itself, so those are useless.
     ;; `(acm-frame-default-face ((t (:background ,overlay-bg))))
     ;; `(acm-frame-select-face ((t (:background ,selection :foreground ,accent))))
     ;; `(acm-frame-border-face ((t (:background ,border))))

     ;; Trailing whitespace.
     ;; This is different from the package called `whitespace`.
     ;; Setting underline is not OK, it blocks region, don't know why.
     `(trailing-whitespace ((t (:background ,guide))))

     ;; Whitespace.
     ;; Make it less annoying.
     `(whitespace-space ((t (:foreground ,guide))))
     `(whitespace-newline ((t (:inherit (whitespace-space)))))
     `(whitespace-missing-newline-at-eof ((t (:inherit (whitespace-space)))))
     `(whitespace-space-after-tab ((t (:inherit (whitespace-space)))))
     `(whitespace-space-before-tab ((t (:inherit (whitespace-space)))))
     `(whitespace-tab ((t (:inherit (whitespace-space)))))
     `(whitespace-trailing ((t (:inherit (whitespace-space)))))

     ;; Compilation.
     `(compilation-face ((t (:foreground ,fg))))
     `(compilation-line-number ((t (:foreground ,mono))))
     `(compilation-column-number ((t (:inherit (compilation-line-number)))))
     `(compilation-mode-line-exit ((t (:inherit (compilation-info) :weight bold))))
     `(compilation-mode-line-fail ((t (:inherit (compilation-error) :weight bold))))

     ;; Search and replace.
     ;; `isearch`: current selected match during search.
     ;; `query-replace`: current match being prompted during replacement.
     ;; `lazy-highlight`: other matches in buffer during search and replace.
     `(isearch ((t (:foreground ,bg :background ,orange))))
     `(isearch-fail ((t (:foreground ,error :background unspecified))))
     `(lazy-highlight ((t (:background ,result-marker :underline ,blue))))
     `(query-replace ((t (:inherit (isearch)))))

     ;; Match in result / candidate lists (e.g., `occur`, `grep`, `xref-match`,
     ;; `consult-highlight-match`, `orderless-match-face-0`).
     `(match ((t (:foreground ,blue :weight bold))))

     ;; Orderless.
     `(orderless-match-face-0 ((t (:inherit (match)))))
     `(orderless-match-face-1 ((t (:foreground ,purple :weight bold))))
     `(orderless-match-face-2 ((t (:foreground ,green :weight bold))))
     `(orderless-match-face-3 ((t (:foreground ,orange :weight bold))))

     ;; Consult.
     `(consult-line-number-prefix ((t (:inherit (line-number)))))
     `(consult-line-number-wrapped ((t (:inherit (line-number) :weight bold))))
     `(consult-preview-match ((t (:inherit (isearch)))))
     `(consult-highlight-match ((t (:inherit (match)))))
     ;; Don't inherit default, because it changes background.
     `(consult-buffer ((t (:foreground ,fg))))
     ;; Like `diff-mode`.
     `(consult-file ((t (:inherit (font-lock-type-face) :weight bold))))

     ;; `diff-mode`.
     ;; The default styles are too noisy.
     ;; Unchanged text and e-mail content of `git format-patch`.
     `(diff-context ((t (:foreground ,fg :background unspecified))))
     ;; Easier to see different files.
     `(diff-header ((t (:inherit (font-lock-preprocessor-face)))))
     ;; Not sure what `diff-index` is.
     `(diff-index ((t (:inherit (diff-header)))))
     ;; File names are important.
     `(diff-file-header ((t (:inherit (font-lock-type-face) :weight bold))))
     `(diff-nonexistent ((t (:inherit (diff-file-header) :foreground ,delete))))
     ;; Easier to see different hunks, they are less important.
     `(diff-hunk-header ((t (:inherit (font-lock-keyword-face)))))
     `(diff-function ((t (:inherit (font-lock-function-name-face)))))
     `(diff-error ((t (:underline (:color ,error)))))
     `(diff-removed ((t (:foreground ,delete :background unspecified))))
     `(diff-added ((t (:foreground ,insert :background unspecified))))
     `(diff-changed ((t (:foreground ,change :background unspecified))))
     `(diff-changed-unspecified ((t (:inherit (diff-changed)))))
     `(diff-indicator-removed ((t (:inherit (diff-removed)))))
     `(diff-indicator-added ((t (:inherit (diff-added)))))
     `(diff-indicator-changed ((t (:inherit (diff-changed)))))
     ;; Using underline to hint char changes is clear.
     `(diff-refine-removed ((t (:background unspecified :underline t))))
     `(diff-refine-added ((t (:background unspecified :underline t))))
     `(diff-refine-changed ((t (:background unspecified :underline t))))

     ;; `smerge-mode`.
     ;; The default styles are too noisy.
     `(smerge-upper ((t (:background unspecified))))
     `(smerge-lower ((t (:background unspecified))))
     `(smerge-base ((t (:background unspecified))))
     `(smerge-markers ((t (:background unspecified :underline t))))
     `(smerge-refined-changed ((t (:inherit (diff-refine-changed)))))
     `(smerge-refined-removed ((t (:inherit (diff-refine-removed)))))
     `(smerge-refined-added ((t (:inherit (diff-refine-added)))))

     ;; `diff-hl`.
     `(diff-hl-change ((t (:inherit (diff-changed)))))
     `(diff-hl-delete ((t (:inherit (diff-removed)))))
     `(diff-hl-insert ((t (:inherit (diff-added)))))

     ;; Dired.
     ;; Isn't it a good idea to use `link` as `dir`?
     `(dired-directory ((t (:inherit (link) :underline nil))))
     `(dired-flagged ((t (:inherit (error) :weight normal))))
     `(dired-marked ((t (:inherit (warning)))))
     `(dired-symlink ((t (:foreground ,cyan))))

     ;; `ansi-color`.
     ;; Also inherited by `ghostel`.
     `(ansi-color-black ((t (:foreground ,black :background ,black))))
     `(ansi-color-red ((t (:foreground ,red :background ,red))))
     `(ansi-color-green ((t (:foreground ,green :background ,green))))
     `(ansi-color-yellow ((t (:foreground ,yellow :background ,yellow))))
     `(ansi-color-blue ((t (:foreground ,blue :background ,blue))))
     `(ansi-color-magenta ((t (:foreground ,purple :background ,purple))))
     `(ansi-color-cyan ((t (:foreground ,cyan :background ,cyan))))
     `(ansi-color-white ((t (:foreground ,white :background ,white))))
     `(ansi-color-bright-black ((t (:foreground ,black-bright :background ,black-bright))))
     `(ansi-color-bright-red ((t (:foreground ,red-bright :background ,red-bright))))
     `(ansi-color-bright-green ((t (:foreground ,green-bright :background ,green-bright))))
     `(ansi-color-bright-yellow ((t (:foreground ,yellow-bright :background ,yellow-bright))))
     `(ansi-color-bright-blue ((t (:foreground ,blue-bright :background ,blue-bright))))
     `(ansi-color-bright-magenta ((t (:foreground ,purple-bright :background ,purple-bright))))
     `(ansi-color-bright-cyan ((t (:foreground ,cyan-bright :background ,cyan-bright))))
     `(ansi-color-bright-white ((t (:foreground ,white-bright :background ,white-bright))))

     ;; Eshell.
     `(eshell-ls-archive ((t (:foreground ,purple :weight bold))))
     `(eshell-ls-backup ((t (:foreground ,yellow))))
     `(eshell-ls-clutter ((t (:inherit (shadow)))))
     `(eshell-ls-directory ((t (:inherit (link) :underline nil))))
     `(eshell-ls-executable ((t (:foreground ,green :weight bold))))
     `(eshell-ls-missing ((t (:inherit (error)))))
     `(eshell-ls-product ((t (:inherit (eshell-ls-backup)))))
     `(eshell-ls-special ((t (:foreground ,orange :weight bold))))
     `(eshell-ls-symlink ((t (:foreground ,cyan :weight bold))))
     `(eshell-ls-unreadable ((t (:inherit (shadow)))))
     `(eshell-prompt ((t (:inherit minibuffer-prompt))))

     ;; `js2-mode`.
     `(js2-error ((t (:underline (:color ,error)))))
     `(js2-external-variable ((t (:foreground ,cyan))))
     `(js2-warning ((t (:underline (:color ,warning)))))
     `(js2-function-call ((t (:inherit (font-lock-function-name-face)))))
     `(js2-function-param ((t (:foreground ,fg))))
     `(js2-jsdoc-tag ((t (:foreground ,purple))))
     `(js2-jsdoc-type ((t (:foreground ,yellow))))
     `(js2-jsdoc-value ((t (:foreground ,red))))
     `(js2-object-property ((t (:foreground ,red))))

     ;; `rainbow-delimiters`.
     `(rainbow-delimiters-depth-1-face ((t (:foreground ,blue))))
     `(rainbow-delimiters-depth-2-face ((t (:foreground ,green))))
     `(rainbow-delimiters-depth-3-face ((t (:foreground ,orange))))
     `(rainbow-delimiters-depth-4-face ((t (:foreground ,cyan))))
     `(rainbow-delimiters-depth-5-face ((t (:foreground ,purple))))
     `(rainbow-delimiters-depth-6-face ((t (:foreground ,yellow))))
     `(rainbow-delimiters-depth-7-face ((t (:inherit (rainbow-delimiters-depth-1-face)))))
     `(rainbow-delimiters-depth-8-face ((t (:inherit (rainbow-delimiters-depth-2-face)))))
     `(rainbow-delimiters-depth-9-face ((t (:inherit (rainbow-delimiters-depth-3-face)))))
     `(rainbow-delimiters-depth-10-face ((t (:inherit (rainbow-delimiters-depth-4-face)))))
     `(rainbow-delimiters-depth-11-face ((t (:inherit (rainbow-delimiters-depth-5-face)))))
     `(rainbow-delimiters-depth-12-face ((t (:inherit (rainbow-delimiters-depth-6-face)))))
     `(rainbow-delimiters-unmatched-face ((t (:inherit (error)))))

     ;; `show-paren`.
     `(show-paren-match ((t (:inherit (success) :underline t))))
     `(show-paren-mismatch ((t (:inherit (error) :underline t))))

     ;; `web-mode`.
     `(web-mode-doctype-face ((t (:inherit (font-lock-comment-face)))))
     `(web-mode-error-face ((t (:inherit (error)))))
     `(web-mode-html-attr-equal-face ((t (:foreground ,fg :background unspecified))))
     `(web-mode-html-attr-name-face ((t (:foreground ,orange))))
     `(web-mode-html-tag-bracket-face ((t (:foreground ,fg :background unspecified))))
     `(web-mode-html-tag-face ((t (:foreground ,red))))
     `(web-mode-symbol-face ((t (:foreground ,orange))))

     ;; `nxml`.
     `(nxml-attribute-local-name ((t (:foreground ,orange))))
     `(nxml-element-local-name ((t (:foreground ,red))))
     `(nxml-markup-declaration-delimiter ((t (:inherit (font-lock-comment-face nxml-delimiter)))))
     `(nxml-processing-instruction-delimiter ((t (:inherit (nxml-markup-declaration-delimiter)))))

     ;; `rpm-spec-mode`.
     `(rpm-spec-tag-face ((t (:inherit (font-lock-type-face)))))
     `(rpm-spec-obsolete-tag-face ((t (:inherit (font-lock-warning-face)))))
     `(rpm-spec-macro-face ((t (:inherit (font-lock-function-name-face)))))
     `(rpm-spec-section-face ((t (:inherit (font-lock-keyword-face)))))
     `(rpm-spec-package-face ((t (:inherit (font-lock-constant-face)))))
     `(rpm-spec-var-face ((t (:inherit (font-lock-variable-name-face)))))
     `(rpm-spec-doc-face ((t (:inherit (font-lock-doc-face)))))
     `(rpm-spec-dir-face ((t (:inherit (font-lock-builtin-face)))))
     `(rpm-spec-ghost-face ((t (:inherit (font-lock-builtin-face)))))

     ;; Native line numbers (version >=26).
     `(line-number ((t (:foreground ,gutter :background unspecified))))
     `(line-number-current-line ((t (:foreground ,fg :background unspecified))))
     ;; `linum`.
     `(linum ((t (:inherit (line-number)))))
     ;; `hlinum`.
     `(linum-highlight-face ((t (:inherit (line-number-current-line)))))

     ;; Fill column indicator.
     ;; Inherit shadow, so no background is set, and then use better color, and
     ;; ignore styles.
     `(fill-column-indicator ((t (:foreground ,guide))))

     ;; Highlight indent guides.
     ;; Similiar to fill column indicator. I don't use responsive guides so
     ;; those are enough.
     `(highlight-indent-guides-character-face ((t (:foreground ,guide))))
     `(highlight-indent-guides-odd-face ((t (:inherit (highlight-indent-guides-character-face)))))
     `(highlight-indent-guides-even-face ((t (:inherit (highlight-indent-guides-character-face)))))

     ;; `regexp-builder`.
     `(reb-match-0 ((t (:background ,result-marker))))
     `(reb-match-1 ((t (:inherit (reb-match-0) :foreground ,purple :weight semi-bold))))
     `(reb-match-2 ((t (:inherit (reb-match-0) :foreground ,green :weight semi-bold))))
     `(reb-match-3 ((t (:inherit (reb-match-0) :foreground ,yellow :weight semi-bold))))

     ;; Desktop entry.
     `(desktop-entry-deprecated-keyword-face ((t (:inherit (font-lock-warning-face)))))
     `(desktop-entry-group-header-face ((t (:inherit (font-lock-type-face)))))
     `(desktop-entry-locale-face ((t (:inherit (font-lock-string-face)))))
     `(desktop-entry-unknown-keyword-face ((t (:inherit (font-lock-keyword-face) :underline (:color ,error)))))
     `(desktop-entry-value-face ((t (:foreground ,fg :background unspecified))))

     ;; `latex-mode`.
     `(font-latex-sectioning-0-face ((t (:foreground ,blue :height 1.0))))
     `(font-latex-sectioning-1-face ((t (:inherit (font-latex-sectioning-0-face)))))
     `(font-latex-sectioning-2-face ((t (:inherit (font-latex-sectioning-0-face)))))
     `(font-latex-sectioning-3-face ((t (:inherit (font-latex-sectioning-0-face)))))
     `(font-latex-sectioning-4-face ((t (:inherit (font-latex-sectioning-0-face)))))
     `(font-latex-sectioning-5-face ((t (:inherit (font-latex-sectioning-0-face)))))
     `(font-latex-bold-face ((t (:weight bold))))
     `(font-latex-italic-face ((t (:slant italic))))
     `(font-latex-warning-face ((t (:inherit (font-lock-warning-face)))))
     `(font-latex-doctex-preprocessor-face ((t (:inherit (font-lock-preprocessor-face)))))
     `(font-latex-script-char-face ((t (:inherit (font-lock-negation-char-face)))))

     ;; `org-mode`.
     `(org-date ((t (:foreground ,cyan))))
     `(org-document-info ((t (:foreground ,mono))))
     `(org-document-info-keyword ((t (:inherit (org-meta-line) :underline t))))
     `(org-document-title ((t (:weight bold))))
     `(org-done ((t (:inherit (success) :weight bold))))
     `(org-footnote ((t (:foreground ,cyan))))
     `(org-hide ((t (:foreground ,bg))))
     `(org-sexp-date ((t (:inherit (org-date)))))
     `(org-todo ((t (:inherit (error)))))

     ;; `calendar`.
     `(diary ((t (:foreground ,yellow))))
     `(holiday ((t (:foreground ,green))))

     ;; `ruler-mode`
     `(ruler-mode-default ((t (:background ,overlay-bg :foreground ,ui-fg :box (:color ,border :line-width (-1 . -1))))))
     `(ruler-mode-column-number ((t (:inherit (ruler-mode-default)))))
     `(ruler-mode-comment-column ((t (:inherit (ruler-mode-default) :foreground ,red))))
     ;; Because cursor is always in current column so accent is OK here.
     `(ruler-mode-current-column ((t (:inherit (ruler-mode-default) :foreground ,accent))))
     `(ruler-mode-fill-column ((t (:inherit (ruler-mode-default) :foreground ,orange))))
     `(ruler-mode-fringes ((t (:inherit (ruler-mode-default) :foreground ,green))))
     `(ruler-mode-margins ((t (:inherit (ruler-mode-default)))))
     `(ruler-mode-goal-column ((t (:inherit (ruler-mode-default) :foreground ,cyan))))
     `(ruler-mode-tab-stop ((t (:inherit (ruler-mode-default) :foreground ,ui-subtle))))

     ;; `undo-tree`.
     `(undo-tree-visualizer-current-face ((t (:foreground ,red))))
     `(undo-tree-visualizer-register-face ((t (:foreground ,orange))))
     `(undo-tree-visualizer-unmodified-face ((t (:foreground ,cyan))))

     ;; tab-bar-mode
     `(tab-bar-tab-inactive ((t (:inherit (shadow) :background ,overlay-bg))))
     ;; Inherit `default` instead of `:background unspecified`, otherwise
     ;; `tab-bar`'s background will show through.
     `(tab-bar-tab          ((t (:inherit (default) :foreground ,purple))))
     `(tab-bar              ((t (:background ,overlay-bg)))))))

;; Emacs assumes each theme has its own file, and will check whether theme file
;; is in `(custom-available-themes)` before enabling it. To make `toggle-theme`
;; work, we have to put variants into different files, and load those files
;; independently, instead of merge them into one file.

;; Automatically add package directory to theme load path, otherwise Emacs cannot
;; load themes in this directory.
;;;###autoload
(and load-file-name
     (boundp 'custom-theme-load-path)
     (add-to-list 'custom-theme-load-path
                  (file-name-as-directory (file-name-directory load-file-name))))

(provide 'alynx-one-themes)

;;; alynx-one-themes.el ends here.
