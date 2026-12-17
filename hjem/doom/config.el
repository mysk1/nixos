;; Doom exposes five (optional) variables for controlling fonts in Doom:
;;
;; - `doom-font' -- the primary font to use
;; - `doom-variable-pitch-font' -- a non-monospace font (where applicable)
;; - `doom-big-font' -- used for `doom-big-font-mode'; use this for
;;   presentations or streaming.
;; - `doom-symbol-font' -- for symbols
;; - `doom-serif-font' -- for the `fixed-pitch-serif' face
;;
;; See 'C-h v doom-font' for documentation and more examples of what they
;; accept. For example:
;;
;;(setq doom-font (font-spec :family "Fira Code" :size 12 :weight 'semi-light)
;;      doom-variable-pitch-font (font-spec :family "Fira Sans" :size 13))

(setq doom-theme 'doom-mysko)

(setq doom-font (font-spec :family "SpaceMono Nerd Font"))
(setq doom-big-font (font-spec :family "SpaceMono Nerd Font"))

;;Treemacs
(setq treemacs-width 23)
(setq treemacs-indentation 1)
(setq treemacs-position 'right)

;;Set font sizes
(custom-set-faces!
  '(default :height 110)

  '(org-level-8 :inherit outline-3 :height 1.05)
  '(org-level-7 :inherit outline-3 :height 1.05)
  '(org-level-6 :inherit outline-3 :height 1.15)
  '(org-level-5 :inherit outline-3 :height 1.25 :foreground "#eed690")
  '(org-level-4 :inherit outline-3 :height 1.35 :foreground "#d487d4")
  '(org-level-3 :inherit outline-3 :height 1.45)
  '(org-level-2 :inherit outline-2 :height 1.55)
  '(org-level-1 :inherit outline-1 :height 1.65)

  '(org-document-title :height 1.8 :bold t :underline nil)

  ;; bold keywords
  '(font-lock-keyword-face :weight bold)

  ;; code block color
  '(org-block :background "#0a090a"))

;;Tab Indentation
(setq-default indent-tabs-mode nil)
(setq-default tab-width 2)
(setq tab-width 2)
(setq indent-line-function 'insert-tab)

;;Window Padding
(add-to-list 'default-frame-alist '(internal-border-width . 16))

;;Start org with collapsed headers
(setq org-startup-folded t)

(setq display-line-numbers-type t) ;;
(setq org-pretty-entities t)

;;Better Tables
(setq org-modern-table-vertical 1)
(setq org-modern-table t)

(add-hook 'org-mode-hook #'hl-todo-mode)


;;Custom emphasis
(setq org-emphasis-alist
      '(("*" bold)
        ("/" italic)
        ("_" underline)
        ("=" verbatim)
        ("~" code)
        ("+" (:strike-through t))
        ("!" (:background "red" :foreground "black"))))

;;Org capture templates
(after! org
  ;;Seperate buffer when making capture template
  (defun stag-misanthropic-capture (&rest r)
    (delete-other-windows))
  (advice-add #'org-capture-place-template :after 'stag-misanthropic-capture)

  (setq org-directory "~/Notes")
  (setq org-default-notes-file (concat org-directory "inbox.org"))

  (setq org-capture-templates
        '(("p" "Personal")
          ("pr" "Rust")
          ("prn" "Rust notes" entry
           (file+headline "~/Notes/personal/rust.org" "rust notes")
           "* %?\n%U\n")
          ("prp" "Rust projects" entry
           (file+headline "~/Notes/personal/rust.org" "projects and ideas")
           "* %?\n%U\n")

          ("pn" "Nixos")
          ("png" "General" entry
           (file+headline "~/Notes/personal/nixos.org" "general")
           "* %?\n%U\n")
          ("pne" "Emacs" entry
           (file+headline "~/Notes/personal/nixos.org" "emacs")
           "* %?\n%U\n")
          ("pnn" "Nix" entry
           (file+headline "~/Notes/personal/nixos.org" "nix")
           "* %?\n%U\n")

          ("po" "Other" entry (file+olp+datetree "~/Notes/personal/other.org")
           "* %?\n%U\n" :tree-type week)

          ("s" "School")
          ("sl" "Linear Algebra" entry (file+olp+datetree "~/Notes/school/linalg.org")
           "* %?\n%U\n" :tree-type week)
          ("sp" "Prob and Stats" entry (file+olp+datetree "~/Notes/school/stats.org")
           "* %?\n%U\n" :tree-type week)
          ("sc" "Computer Science" entry (file+olp+datetree "~/Notes/school/stats.org")
           "* %?\n%U\n" :tree-type week)

          ("t" "Todo" entry (file+headline "~/Notes/inbox.org" "Tasks")
           "* TODO %?\n%U\n"))))

;;Buffers will refresh when syncthing updates
(global-auto-revert-mode 1)

;;Keybindings
(global-unset-key (kbd "<left>"))
(global-unset-key (kbd "<right>"))
(global-unset-key (kbd "<up>"))
(global-unset-key (kbd "<down>"))

(after! evil-escape
  (setq evil-escape-key-sequence "fj"))


;; Whenever you reconfigure a package, make sure to wrap your config in an
;; `with-eval-after-load' block, otherwise Doom's defaults may override your
;; settings. E.g.
;;
;;   (with-eval-after-load 'PACKAGE
;;     (setq x y))
;;
;; The exceptions to this rule:
;;
;;   - Setting file/directory variables (like `org-directory')
;;   - Setting variables which explicitly tell you to set them before their
;;     package is loaded (see 'C-h v VARIABLE' to look them up).
;;   - Setting doom variables (which start with 'doom-' or '+').
;;
;; Here are some additional functions/macros that will help you configure Doom.
;;
;; - `load!' for loading external *.el files relative to this one
;; - `add-load-path!' for adding directories to the `load-path', relative to
;;   this file. Emacs searches the `load-path' when you load packages with
;;   `require' or `use-package'.
;; - `map!' for binding new keys
;;
;; To get information about any of these functions/macros, move the cursor over
;; the highlighted symbol at press 'K' (non-evil users must press 'C-c c k').
;; This will open documentation for it, including demos of how they are used.
;; Alternatively, use `C-h o' to look up a symbol (functions, variables, faces,
;; etc).
;;
;; You can also try 'gd' (or 'C-c c d') to jump to their definition and see how
;; they are implemented.
