;;; alynx-one-light-theme.el --- Alynx's One Light theme. -*- lexical-binding: t -*-

;;; Commentary:
;; Alynx's One Light theme.

;;; Code:

(require 'alynx-one-themes)

(defconst alynx-one--light-colors
  '(:accent "#526FFF"
            :fg "#383A42"
            :bg "#FAFAFA"
            :bg-hl "#F0F0F1"
            :overlay-bg "#F2F2F2"
            :selection "#E5E5E6"
            :result-marker "#D8DEFB"
            :ui-fg "#424243"
            :ui-subtle "#8E8E90"
            :border "#DBDBDC"
            :gutter "#C2C2C3"
            :guide "#D3D3D5"
            :insert "#2DB448"
            :change "#F2A60D"
            :delete "#FF1414"
            :info "#1492FF"
            :success "#2DB448"
            :warning "#D5880B"
            :error "#F42A2A"
            :mono "#696C77"
            :cyan "#0184BC"
            :blue "#4078F2"
            :purple "#A626A4"
            :green "#50A14F"
            :red "#E45649"
            :orange "#B76B01"
            :yellow "#CB7701"
            :black "#383A42"
            :white "#8E8E90"
            :black-bright "#696C77"
            :red-bright "#DF3525"
            :green-bright "#428642"
            :yellow-bright "#A25F01"
            :blue-bright "#1A5DEF"
            :purple-bright "#851E83"
            :cyan-bright "#016893"
            :white-bright "#A0A1A7")
  "Light variant colors of Alynx One themes.")

(deftheme alynx-one-light
  "Alynx One Light - Alynx's Emacs port of the Atom One Light theme."
  :family 'alynx-one
  :kind 'color-scheme
  :background-mode 'light)

(alynx-one--set-faces 'alynx-one-light alynx-one--light-colors)

;; Emacs automatically decides this for GUI frames, but not TUI frames, and
;; `acm-mode` requires this to correctly generate its colors.
(custom-theme-set-variables 'alynx-one-light '(frame-background-mode 'light))

(provide-theme 'alynx-one-light)

;;; alynx-one-light-theme.el ends here.
