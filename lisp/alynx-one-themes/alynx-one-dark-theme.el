;;; alynx-one-themes.el --- Alynx's One Dark theme. -*- lexical-binding: t -*-

;;; Commentary:
;; Alynx's One Dark theme.

;;; Code:

(require 'alynx-one-themes)

(defconst alynx-one--dark-colors
  '(:accent "#528BFF"
            :fg "#ABB2BF"
            :bg "#282C34"
            :bg-hl "#2C323C"
            :overlay-bg "#252830"
            :selection "#3E4451"
            :result-marker "#324365"
            :ui-fg "#9DA5B4"
            :ui-subtle "#6C717D"
            :border "#181A1F"
            :gutter "#4B5363"
            :guide "#3C4049"
            :insert "#43D08A"
            :change "#E0C285"
            :delete "#E05252"
            :info "#6494ED"
            :success "#73C990"
            :warning "#E2C08D"
            :error "#FF6347"
            :mono "#828997"
            :cyan "#56B6C2"
            :blue "#61AFEF"
            :purple "#C678DD"
            :green "#98C379"
            :red "#E06C75"
            :orange "#D19A66"
            :yellow "#E5C07B"
            :black "#3E4451"
            :white "#9DA5B4"
            :black-bright "#5C6370"
            :red-bright "#E78E95"
            :green-bright "#AED095"
            :yellow-bright "#ECD09D"
            :blue-bright "#86C2F3"
            :purple-bright "#D499E5"
            :cyan-bright "#74C3CD"
            :white-bright "#D7DAE0")
  "Dark variant colors of Alynx One themes.")

(deftheme alynx-one-dark
  "Alynx One Dark - Alynx's Emacs port of the Atom One Dark theme."
  :family 'alynx-one
  :kind 'color-scheme
  :background-mode 'dark)

(alynx-one--set-faces 'alynx-one-dark alynx-one--dark-colors)

;; Emacs automatically decides this for GUI frames, but not TUI frames, and
;; `acm-mode` requires this to correctly generate its colors.
(custom-theme-set-variables 'alynx-one-dark '(frame-background-mode 'dark))

(provide-theme 'alynx-one-dark)

;;; alynx-one-dark-theme.el ends here.
