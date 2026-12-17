;; -*- lexical-binding: t -*-
(add-hook 'after-init-hook
           (lambda () (setq gc-cons-threshold 800000))) ; 800KB
 (setq gc-cons-threshold 100000000
       read-process-output-max (* 1024 1024)
       load-prefer-newer t
       user-full-name "Daniel Figueroa"
       use-short-answers t)
 (defun display-startup-time ()
   (message "Emacs loaded in %s with %d garbage collections."
            (format "%.2f seconds"
       			   (float-time
       				(time-subtract after-init-time before-init-time)))
            gcs-done))

 (add-hook 'emacs-startup-hook #'display-startup-time)

(require 'package)
  (add-to-list 'package-archives
               '("melpa" . "https://melpa.org/packages/") t)

  (package-initialize)
  (unless package-archive-contents
    (package-refresh-contents))

  (setq use-package-always-ensure t)

  (use-package auto-package-update
    :custom
    (auto-package-update-interval 7)
    (auto-package-update-prompt-before-update t)
    (auto-package-update-hide-results t)
    (auto-package-update-delete-old-versions t)
    :config
    (auto-package-update-maybe)
    (auto-package-update-at-time "11:59"))


  (use-package no-littering)
  (setq custom-file (expand-file-name "custom.el" "~/.config/emacs/"))
  (load custom-file)
  ;; Make sure we load files
  (let ((default-directory "~/.config/emacs/elpa/"))
    (normal-top-level-add-subdirs-to-load-path))

(load-file "~/.config/emacs/local.el")

(setq epg-gpg-program "gpg2")
(setq auth-sources
	  '((:source "~/.config/emacs/secrets/authinfo.gpg")))
(setq epg-pinentry-mode 'loopback)

(tool-bar-mode -1)
(menu-bar-mode -1)
(scroll-bar-mode -1)
(transient-mark-mode t)
(show-paren-mode 1)
(window-divider-mode)
(column-number-mode t)
(size-indication-mode t)
(blink-cursor-mode -1)
(global-display-line-numbers-mode t)
(recentf-mode 1)
(savehist-mode 1)
(save-place-mode 1)
(line-number-mode t)
(repeat-mode)
(winner-mode)

(setq next-line-add-newlines t
      history-length 25
      global-auto-revert-non-file-buffers nil
      use-dialog-box nil
      kill-whole-line t
      next-screen-context-lines 10
      kill-do-not-save-duplicates t
      cursor-type 'box
      use-package-enable-imenu-support t
      mark-ring-max 30
      set-mark-command-repeat-pop t
	  use-package-enable-imenu t)


(dolist (mode '(org-mode-hook
                term-mode-hook
                treemacs-mode-hook
                eshell-mode-hook
                markdown-mode-hook))
  (add-hook mode (lambda () (display-line-numbers-mode -1))))

(setq initial-scratch-message (concat
                               ";;; Emacs started: "
                               (format-time-string "%Y-%m-%d - %H:%m")
                               "\n;;; What do you want to automate today?\n"))

(setq ring-bell-function 'ignore
      x-select-enable-clipboard t
      inhibit-startup-screen t
      confirm-kill-emacs 'y-or-n-p
      dired-dwim-target t
      delete-by-moving-to-thrash t
      global-auto-revert-non-file-buffers t
      auto-save-file-name-transforms '((".*" "~/.emacs_autosave/" t))
      backup-directory-alist '(("." . "~/.emacs_backups"))
      proced-enable-color-flag t
      create-lockfiles nil
	  read-process-output-max (* 4 1024 1024) ; 4MB
	  save-interprogram-paste-before-kill t
	  help-window-select t
	  package-install-upgrade-built-in t
	  compilation-scroll-output t
	  compilation-max-output-line-length nil)

(make-directory "~/.emacs_backups/" t)
(make-directory "~/.emacs_autosave/" t)

;; Disable warnings for native comp
(setq native-comp-async-report-warnings-errors nil)

;;Enable Hippie Expand
(global-set-key [remap dabbrev-expand] 'hippie-expand)

(put 'narrow-to-region 'disabled nil)

(setq-default bidi-display-reordering 'left-to-right
              bidi-paragraph-direction 'left-to-right)
(setq bidi-inhibit-bpa t)

(global-set-key (kbd "<escape>") 'keyboard-escape-quit)
(global-unset-key (kbd "C-z"))

(defun close-frame-p ()
  (interactive)
  (if (yes-or-no-p "Close Frame?") 
      (delete-frame)))
(if (daemonp)
    (global-set-key (kbd "C-x C-c") 'close-frame-p))

(setq scroll-step 1
      scroll-conservatively 10000
      auto-window-vscroll nil)

(setq dired-listing-switches "-alh"
      dired-kill-when-opening-new-dired-buffer t)

(use-package dired-open
  :config
  (setq dired-open-extensions '(("mp4" . "vlc"))))

;; (setq ibuffer-saved-filters-groups
;; 	  '(("Main"
;; 		 ("Lisp" (mode . emacs-lisp-mode))
;; 		 ("Elixir" (mode . elixir-ts-mode))
;; 		 ("Java" (mode . java-ts-mode))
;; 		 ("JavaScript" (or (mode . js-ts-mode) (mode . tsx-ts-mode)))
;; 		 ("Shell" (or (mode . eshell-mode) (mode . shell-mode))))
;; 		("Programming"
;; 		 (or (derived-mode . prog-mode) (mode . ess-mode))))

(use-package remember
  :config
  (setq remember-data-directory "~/.config/emacs/var/remember/notes"
        remember-notes-initial-major-mode 'org-mode
        remember-time-format "%Y-%m-%d %H:%M"
        remember-annotation "")
  :bind (("C-x M-r" . remember)
         ("C-x M-R" . remember-clipboard)))

(use-package all-the-icons)
(use-package all-the-icons-dired
  :config
  (add-hook 'dired-mode-hook 'all-the-icons-dired-mode))

(use-package ef-themes)
(load-theme 'ef-cherie)

(doom-modeline-mode)

(use-package spacious-padding
  :config
  (setq spacious-padding-subtle-mode-line
        `(:mode-line-active 'default
							:mode-line-inactive vertical-border))
  :init
  (spacious-padding-mode))

(use-package rainbow-delimiters
  :hook (prog-mode . rainbow-delimiters-mode))
(use-package rainbow-mode
  :hook (prog-mode . rainbow-mode))

(use-package fontaine
  :config
  (setq fontaine-presets
        '((tight
           :default-family "JetBrains Mono Thin"
           :default-height 60
           :fixed-pitch-family "JetBrains Mono Thin"
           :variable-pitch-family "Iosevka"
           :italic-family "JetBrains Mono"
           :line-spacing 1)
          (regular
           :default-family "Jetbrains Mono Thin"
           :default-height 110
           :fixed-pitch-family "JetBrains Mono Thin"
           :variable-pitch-family "Iosevka Thin"
           :italic-family "JetBrains Mono"
           :line-spacing 1)
          (large
           :default-family "JetBrains Mono"
           :default-height 140
           :fixed-pitch-family "JetBrains Mono"
           :variable-pitch-family "Iosevka"
           :italic-family "JetBrains Mono"
           :line-spacing 1)
          (huge
           :default-family "JetBrains Mono"
           :default-height 260
           :fixed-pitch-family "JetBrains Mono"
           :variable-pitch-family "Iosevka"
           :italic-family "JetBrains Mono"
           :line-spacing 1)
          (work-from-home
           :default-family "JetBrains Mono Thin"
           :default-height 80
           :fixed-pitch-family "JetBrains Mono Thin"
           :variable-pitch-family "Iosevka"
           :italic-family "JetBrains Mono"
           :line-spacing 1))))

(cond ((equal (system-name) "endive") (fontaine-set-preset 'large))
      ((equal (system-name) "archie") (fontaine-set-preset 'regular))
      ((equal (system-name) "slartibartfast") (fontaine-set-preset 'large))
	  ((equal (system-name) "slimbook") (fontaine-set-preset 'tight))
      ((equal "" "") (fontaine-set-preset 'regular)))

(use-package page-break-lines
  :init
  (global-page-break-lines-mode))

(use-package iedit)    
(use-package multiple-cursors
  :bind (("C->" . mc/mark-next-like-this)
         ("C-<" . mc/mark-previous-like-this)
         ("C-c a" . mc/mark-all-like-this)))

(use-package windmove
  :config
  (windmove-default-keybindings 'ctrl))

(use-package ace-window
  :bind
  (("M-o" . ace-window)))


;; Make it so keyboard-escape-quit doesn't delete-other-windows
(require 'cl-lib)
(defadvice keyboard-escape-quit
    (around keyboard-escape-quit-dont-delete-other-windows activate)
  (cl-letf (((symbol-function 'delete-other-windows)
             (lambda () nil)))
    ad-do-it))

(use-package pulsar
  :config
  (pulsar-global-mode))

(use-package ace-jump-mode
  :bind (("C-c SPC" . ace-jump-mode)))

(use-package emr)

(use-package move-text
  :bind (("M-<up>" . move-text-up)
         ("M-<down>" . move-text-down)))

(use-package expand-region
  :bind (("C-=" . 'er/expand-region)))

(use-package treemacs
  :bind
  (("C-c t" . treemacs))
  :config
  (setq treemacs-user-mode-line-format -1))
(use-package treemacs-icons-dired
  :hook (dired-mode . treemacs-icons-dired-enable-once))
(use-package treemacs-magit
  :after (treemacs magit))

(defun aorst/treemacs-setup-title ()
  (let ((bg (face-attribute 'default :background))
		(fg (face-attribute 'default :foreground)))
	(face-remap-add-relative 'header-line
							 :background bg
							 :foreground fg
							 :underline '()
							 :box `(:line-width ,(/ (line-pixel-height) 2) :underline '() :color ,bg :fringe '()))
	
	(face-remap-add-relative 'header-line-inactive
							 :background bg
							 :foreground fg
							 :underline '()
							 :box `(:line-width ,(/ (line-pixel-height) 2) :underline '() :color ,bg :fringe '())))
  (setq mode-line-format '())
  (setq header-line-format
		'((:eval
           (let* ((text (treemacs-workspace->name (treemacs-current-workspace)))
                  (extra-align (+ (/ (length text) 2) 1))
                  (width (- (/ (window-width) 2) extra-align)))
			 (concat (make-string width ?\s) text))))))

(add-hook 'treemacs-mode-hook (lambda () (aorst/treemacs-setup-title)))
(add-hook 'treemacs-mode-hook (lambda() (display-line-numbers-mode -1)))
(add-hook 'pdf-view-mode-hook (lambda() (display-line-numbers-mode -1)))

(use-package transient)
(transient-define-prefix transient-scale-text ()
  "Scale Text in or out"
  ["Actions"
   ("j" "Increase scale" text-scale-increase :transient t)
   ("k" "Decrease scale" text-scale-decrease :transient t)])

(global-set-key (kbd "<f2>") 'transient-scale-text)

(use-package diminish)

(use-package hl-line
  :config (global-hl-line-mode))

(use-package command-log-mode
  :commands command-log-mode)

(use-package which-key
  :init (which-key-mode)
  :diminish which-key-mode
  :config
  (setq which-key-idle-delay 0.5))

(defun add-lines-advice (fn act-popup-dim)
  (let ((height (car act-popup-dim))
					(width (cdr act-popup-dim)))
				(funcall fn (cons (+ height 1) width))))


(advice-add #'which-key--show-popup :around
			#'add-lines-advice)
;; Removing advice.
;; (advice-mapc (lambda (x y)
;; 			   (advice-remove 'which-key--show-popup x)
;; 			   (insert (format "\n%s\n" x))
;; 			   )  'which-key--show-popup)

(use-package undo-tree
  :init
  (global-undo-tree-mode)
  :config 
  (setq undo-tree-history-directory-alist '(("." . "~/.config/emacs/undo"))))

(use-package vertico
  :init
  (vertico-mode)
  :config
  (setq vertico-resize -1)
  (setq vertico-count 15)
  (setq vertico-cycle t))

(use-package vertico-posframe
  :config
  (vertico-posframe-mode 1)
  (setq vertico-posframe-parameters
		'((left-fringe . 16)
          (right-fringe . 16))))

(use-package consult
  :bind
  (("C-s"     . consult-line)
   ("C-x b"   . consult-buffer)
   ("C-c r m" . consult-bookmark)
   ("C-y"     . consult-yank-pop))
  :config
  (setq consult-fontify-max-size 1024))

(use-package consult-project-extra
  :bind
  (("C-x p f" . consult-project-extra-find)))

(use-package consult-flycheck)
(use-package consult-eglot)

(use-package orderless
  :init
  (setq completion-styles '(orderless flex)
        completion-category-defaults nil
        completion-category-overrides '((file (styles partial-completion)))))

(use-package marginalia
  :bind (:map minibuffer-local-map
              ("M-A" . marginalia-cycle))
  :init
  (marginalia-mode))

(use-package corfu
  :custom
  (corfu-cycle t)                ;; Enable cycling for `corfu-next/previous'
  (corfu-auto t)                 ;; Enable auto completion
  (corfu-separator ?\s)          ;; Orderless field separator
  (corfu-quit-at-boundary nil)   ;; Never quit at completion boundary
  (corfu-quit-no-match t)        ;; Never quit, even if there is no match
  (corfu-preview-current t)      ;; Enable current candidate preview
  (corfu-preselect 'prompt)      ;; Preselect the prompt
  (corfu-on-exact-match nil)     ;; Configure handling of exact matches
  (corfu-scroll-margin 5)        ;; Use scroll margin
  (corfu-min-width 80)
  (corfu-echo-documentation t)
  (corfu-preselect-first t)
  (corfu-popupinfo-direction 'right)
  (corfu-popupinfo-delay 0.3)
  :hook ((prog-mode . corfu-mode))
  ;; Recommended: Enable Corfu globally.  This is recommended since Dabbrev can
  ;; be used globally (M-/).  See also the customization variable
  ;; `global-corfu-modes' to exclude certain modes.
  :init
  (global-corfu-mode)
  (corfu-popupinfo-mode))

(use-package kind-icon
  :after corfu
  :custom
  (kind-icon-use-icons t)
  (kind-icon-default-face 'corfu-default) ; Have background color be the same as `corfu' face background
  (kind-icon-blend-background nil)  ; Use midpoint color between foreground and background colors ("blended")?
  (kind-icon-blend-frac 0.08)

  ;; NOTE 2022-02-05: `kind-icon' depends `svg-lib' which creates a cache
  ;; directory that defaults to the `user-emacs-directory'. Here, I change that
  ;; directory to a location appropriate to `no-littering' conventions, a
  ;; package which moves directories of other packages to sane locations.
  (svg-lib-icons-dir (no-littering-expand-var-file-name "svg-lib/cache/")) ; Change cache dir
  :config
  (add-to-list 'corfu-margin-formatters #'kind-icon-margin-formatter) ; Enable `kind-icon'
  )

(use-package embark
  :bind
  (("C-." . embark-act)
   ("C-M-;" . embark-dwim))
  :init
  ;; Optionally replace the key help with a completing-read interface
  (setq prefix-help-command #'embark-prefix-help-command)
  :config
  (add-to-list 'display-buffer-alist
               '("\\`\\*Embark Collect \\(Live\\|Completions\\)\\*"
                 nil
                 (window-parameters (mode-line-format . none)))))

(use-package embark-consult
  :hook
  (embark-collect-mode . consult-preview-at-point-mode))

(use-package proced)

(setq list-matching-lines-default-context-lines 2)

(use-package direnv
  :config
  (direnv-mode))

(use-package tmr
  :config
  (tmr-mode-line-mode t)
  (setq tmr-sound-file "~/Music/notification.wav"))

(add-to-list 'display-buffer-alist
			 '("\\\\*tmr-tabulated-view\\\\*"
			   (display-buffer-in-side-window)
			   (side . top)
			   (slot . 4)
			   (window-height . 0.1)))

(use-package mastodon
  :config
  (setq mastodon-instance-url "https://genserver.social")
  (setq mastodon-active-user "entilldaniel"))

(use-package erc)

(use-package elfeed
  :config
  (setq elfeed-feeds '("https://planet.emacslife.com/atom.xml")))

(use-package empv
  :config (setq empv-radio-channels
				'(("SomaFM - Groove Salad" . "http://www.somafm.com/groovesalad.pls")
				  ("SomaFM - Drone Zone" . "http://www.somafm.com/dronezone.pls")
				  ("SomaFM - Dark Zone" . "https://somafm.com/darkzone.pls")
				  ("SomaFM - The Trip" . "https//somafm.com/thetrip.pls")
				  ("SomaFM - Lush" . "https//somafm.com/lush.pls")
				  ("SomaFM - Deep Space One" . "https//somafm.com/deepspaceone.pls")
				  ("SomaFM - Vaporwaves" . "https://somafm.com/vaporwaves.pls"))))

(use-package markdown-mode
  :hook
  (markdown-mode . nb/markdown-unhighlight)
  :config
  (defvar nb/current-line '(0 . 0)
    "(start . end) of current line in current buffer")
  (make-variable-buffer-local 'nb/current-line)

  (defun nb/unhide-current-line (limit)
    "Font-lock function"
    (let ((start (max (point) (car nb/current-line)))
          (end (min limit (cdr nb/current-line))))
      (when (< start end)
        (remove-text-properties start end
                                '(invisible t display "" composition ""))
        (goto-char limit)
        t)))

  (defun nb/refontify-on-linemove ()
    "Post-command-hook"
    (let* ((start (line-beginning-position))
           (end (line-beginning-position 2))
           (needs-update (not (equal start (car nb/current-line)))))
      (setq nb/current-line (cons start end))
      (when needs-update
        (font-lock-fontify-block 3))))

  (defun nb/markdown-unhighlight ()
    "Enable markdown concealling"
    (interactive)
    (markdown-toggle-markup-hiding 'toggle)
    (font-lock-add-keywords nil '((nb/unhide-current-line)) t)
    (add-hook 'post-command-hook #'nb/refontify-on-linemove nil t))
  :custom-face
  (markdown-header-delimiter-face ((t (:foreground "#616161" :height 0.9))))
  (markdown-header-face-1 ((t (:height 1.2  :foreground "#A3BE8C" :weight extra-bold :inherit markdown-header-face))))
  (markdown-header-face-2 ((t (:height 1.15  :foreground "#EBCB8B" :weight extra-bold :inherit markdown-header-face))))
  (markdown-header-face-3 ((t (:height 1.1  :foreground "#D08770" :weight extra-bold :inherit markdown-header-face))))
  (markdown-header-face-4 ((t (:height 1.1 :foreground "#BF616A" :weight bold :inherit markdown-header-face))))
  (markdown-header-face-5 ((t (:height 1.1  :foreground "#b48ead" :weight bold :inherit markdown-header-face))))
  (markdown-header-face-6 ((t (:height 1.05 :foreground "#5e81ac" :weight semi-bold :inherit markdown-header-face))))
  :hook
  (markdown-mode . abbrev-mode))

(defun org-mode-setup ()
  (org-indent-mode)
  (variable-pitch-mode)
  (visual-line-mode))

(defun org-font-setup ()
  ;; Ensure that anything that should be fixed-pitch in Org files appears that way
  (set-face-attribute 'org-block nil :foreground nil :inherit 'fixed-pitch)
  (set-face-attribute 'org-code nil   :inherit '(shadow fixed-pitch))
  (set-face-attribute 'org-table nil   :inherit '(shadow fixed-pitch))
  (set-face-attribute 'org-verbatim nil :inherit '(shadow fixed-pitch))
  (set-face-attribute 'org-special-keyword nil :inherit '(font-lock-comment-face fixed-pitch))
  (set-face-attribute 'org-meta-line nil :inherit '(font-lock-comment-face fixed-pitch))
  (set-face-attribute 'org-checkbox nil :inherit 'fixed-pitch)

  ;;stolend from org-superstar examples
  ;; set basic title font
  (set-face-attribute 'org-level-8 nil :weight 'bold :inherit 'default)
  ;; Low levels are unimportant => no scaling
  (set-face-attribute 'org-level-7 nil :inherit 'org-level-8)
  (set-face-attribute 'org-level-6 nil :inherit 'org-level-8)
  (set-face-attribute 'org-level-5 nil :inherit 'org-level-8)
  (set-face-attribute 'org-level-4 nil :inherit 'org-level-8)
  ;; Top ones get scaled the same as in LaTeX (\large, \Large, \LARGE)
  (set-face-attribute 'org-level-3 nil :inherit 'org-level-8 :height 1.1) ;\large
  (set-face-attribute 'org-level-2 nil :inherit 'org-level-8 :height 1.2) ;\Large
  (set-face-attribute 'org-level-1 nil :inherit 'org-level-8 :height 1.3) ;\LARGE
  )


(defun org-mode-visual-fill ()
  (setq visual-fill-column-width 140
        visual-fill-column-center-text t)
  (visual-fill-column-mode 1))

(use-package visual-fill-column
  :hook (org-mode . org-mode-visual-fill))

(use-package org-superstar
  :config
  (setq
   org-superstar-leading-bullet "."
   org-superstar-remove-leading-stars t
   org-superstar-headline-bullets-list '("¹" "²" "³" "⁴" "⁵" "⁶" "⁷"))
  :hook
  (org-mode . org-superstar-mode))

(setq org-journal-file (concat "~/Documents/org/journal.org"))

(setq calendar-week-start-day 1)
(setq org-agenda-files (list "~/Documents/org" "~/Documents/org/calendars"))

(setq org-refile-targets '((nil :maxlevel . 9)
                           (org-agenda-files :maxlevel . 9)))
(setq org-outline-path-complete-in-steps nil)  ;; Refile in a single go
(setq org-refile-use-outline-path t)           ;; Show full paths for refiling
(advice-add 'org-refile :after 'org-save-all-org-buffers)

(defun df/project-notes-path ()
  "uses project.el project name to get the current path of the project"
  (let ((path (concat (project-root (project-current)) ".notes.org")))
    (find-file path)
    (unless (org-find-exact-headline-in-buffer "Notes")
      (org-insert-heading nil nil t)
      (insert "Notes"))))

(defun df/org-family-capture-heading ()
  (goto-char (org-find-exact-headline-in-buffer
			  (completing-read "Which heading? " '("Otis" "Milo" "Sofia" "Daniel" "Familj") nil t)))
  (end-of-line))

(setq org-capture-templates
      '(("t" "TODO" entry (file+headline "~/Documents/org/inbox.org" "Tasks")
         "** TODO %?\n %i\n")
        ("b" "INBOX" entry (file+headline "~/Documents/org/inbox.org" "Inbox")
         "**  %?\n %i\n")
        ("i" "IDEA" entry (file+headline "~/Documents/org/ideas.org" "Ideas")
         "** %?\n %i\n")
        ("n" "NOTE" entry (file+headline "~/Documents/org/inbox.org" "Notes")
         "** %?\n %i\n")
        ("p" "Project Note" entry (function df/project-notes-path)
         "** %?\n %i\n")
		("f" "Family Item" entry (file+function "~/Documents/org/family.org" df/org-family-capture-heading)
		 "** %?\n %i\n")
		("d" "Journal" entry (file+headline "~/Documents/vaults/main/personal/orgs/dev-diary.org" "Developer Diary")
         "** %<%Y-%m-%d> - %?\n %i\n")
        ("o" "OBSIDIAN ENTRY" entry (file+headline "~/Documents/org/obsidian.org" "Obisidan Entries")
         "** %?\n %i\n")))

(add-hook 'org-capture-mode-hook 'delete-other-windows)
(global-set-key (kbd "C-c c") 'org-capture)

(defun myfuns/start-presentation ()
  (interactive)
  (org-present-big)
  (org-display-inline-images)
  (org-present-hide-cursor)
  (org-present-read-only))

(defun myfuns/end-presentation ()
  (interactive)
  (org-present-small)
  (org-remove-inline-images)
  (org-present-show-cursor)
  (org-present-read-write))

(use-package org-present)
(add-hook 'org-present-mode-hook 'myfuns/start-presentation)
(add-hook 'org-present-mode-quit-hook 'myfuns/end-presentation)

(require 'org-tempo)
(add-to-list 'org-structure-template-alist '("bash"   . "src bash"))
(add-to-list 'org-structure-template-alist '("py"  . "src python"))
(add-to-list 'org-structure-template-alist '("ex" . "src elixir"))
(add-to-list 'org-structure-template-alist '("sql" . "src sql"))
(add-to-list 'org-structure-template-alist '("el"  . "src emacs-lisp"))
(add-to-list 'org-structure-template-alist '("mmd" . "src mermaid"))

(org-babel-do-load-languages
 'org-babel-load-languages
 '((emacs-lisp . t)
   (elixir . t)
   (python . t)
   (sql . t)))

(setq org-confirm-babel-evaluate nil)

(defun org-babel-tangle-config ()
  (when (eq (string-match "/home/hubbe/.dotfiles/.*.org" (buffer-file-name)) 0)
    (let ((org-confirm-babel-evaluate nil))
      (org-babel-tangle))))

(add-hook 'org-mode-hook (lambda () (add-hook 'after-save-hook #'org-babel-tangle-config)))

(use-package exec-path-from-shell
  :config
  (setq exec-path-from-shell-arguments '("-l" "-i"))
  (when (daemonp)
    (exec-path-from-shell-initialize)))

(use-package vterm
  :commands vterm
  :config
  (setq vterm-shell "bash")
  (setq vterm-max-scrollback 5000))

(use-package magit
  :commands (magit-status magit-get-current-branch)
  :custom
  (magit-display-buffer-function #'magit-display-buffer-same-window-except-diff-v1))

(use-package eglot
  :ensure nil
  :defer t
  :bind (("C-x |" . eglot-code-actions))
  :hook ((elixir-mode . eglot-ensure)
         (rust-mode . eglot-ensure)
         (tsx-ts-mode . eglot-ensure)
         (js-ts-mode . eglot-ensure)
         (typescript-ts-mode . eglot-ensure)
         (bash-ts-mode . eglot-ensure)
         (markdown-ts-mode . eglot-ensure)
         (go-ts-mode . eglot-ensure)
         (html-mode . eglot-ensure)
		 (kotlin-ts-mode . eglot-ensure)
		 (java-ts-mode . eglot-java-mode))
  :config
  (add-to-list
   'eglot-server-programs '(elixir-ts-mode "elixir-ls"))
  (add-to-list
   'eglot-server-programs '((typescript-ts-mode) "typescript-language-server" "--stdio"))
  (add-to-list
   'eglot-server-programs '((tsx-ts-mode) "typescript-language-server" "--stdio"))
  (add-to-list
   'eglot-server-programs '((js-ts-mode) "typescript-language-server" "--stdio"))
  (add-to-list
   'eglot-server-programs '((html-mode) "vscode-html-language-server" "--stdio"))
  (add-to-list
   'eglot-server-programs '((css-mode) "vscode-css-language-server"))
  (add-to-list
   'eglot-server-programs '((json-ts-mode) "vscode-json-language-server"))
  (add-to-list
   'eglot-server-programs '((python-ts-mode) "pylsp"))
  (add-to-list
   'eglot-server-programs '((clojure-ts-mode) "clojure-lsp"))
  
  :custom
  ((eglot-autoshutdown t)))

(use-package flycheck-eglot
  :ensure t
  :after (flycheck eglot)
  :config
  (global-flycheck-eglot-mode 1))

(use-package eglot-java
:config
(setq eglot-java-server-options
      '(:initializationOptions
        (:configuration
         (:updateBuildConfiguration "interactive")))))

(use-package eldoc-box)

(defun eglot-open-link ()
  (interactive)
  (if-let* ((url (get-text-property (point) 'help-echo)))
      (browse-url url)
    (user-error "No URL at point")))

(define-advice eldoc-display-in-buffer (:after (&rest _) update-keymap)
  (with-current-buffer eldoc--doc-buffer
    (keymap-local-set "RET" #'eglot-open-link)))

(use-package restclient)

(use-package yasnippet
  :init
  (yas-global-mode 1)
  :config
  (setq yas-snippet-dirs '("~/.config/emacs/snippets")))

(use-package flycheck
  :hook (after-init . global-flycheck-mode)
  :config
  (flymake-mode nil)
  (advice-add 'flycheck-eslint-config-exists-p :override (lambda() t)))

(use-package docker)

(use-package editorconfig
  :ensure t
  :config
  (editorconfig-mode 1))

;; (setq indent-line-function 'insert-tab)
(setq-default tab-width 4)
(custom-set-variables
 '(tab-stop-list '(4 8 12)))

(setq treesit-language-source-alist
      '((heex       "https://github.com/phoenixframework/tree-sitter-heex")
        (elixir     "https://github.com/elixir-lang/tree-sitter-elixir")
        (dockerfile "https://github.com/camdencheek/tree-sitter-dockerfile")
        (tsx        "https://github.com/tree-sitter/tree-sitter-typescript" "master" "tsx/src")
        (typescript "https://github.com/tree-sitter/tree-sitter-typescript" "master" "typescript/src")
        (javascript "https://github.com/tree-sitter/tree-sitter-javascript" "master" "src")
        (json       "https://github.com/tree-sitter/tree-sitter-json")
        (css        "https://github.com/tree-sitter/tree-sitter-css")
        (elisp      "https://github.com/Wilfred/tree-sitter-elisp")
        (go         "https://github.com/tree-sitter/tree-sitter-go")
        (gomod      "https://github.com/camdencheek/tree-sitter-go-mod")
        (python     "https://github.com/tree-sitter/tree-sitter-python")
        (toml       "https://github.com/tree-sitter/tree-sitter-toml")
        (bash       "https://github.com/tree-sitter/tree-sitter-bash")
        (markdown   "https://github.com/ikatyang/tree-sitter-markdown")
        (java       "https://github.com/tree-sitter/tree-sitter-java")
        (yaml       "https://github.com/ikatyang/tree-sitter-yaml")
		(kotlin     "https://github.com/fwcd/tree-sitter-kotlin")))

(setq major-mode-remap-alist
      '((elixir-mode . elixir-ts-mode)
        (rust-mode . rust-ts-mode)
        (js-mode . js-ts-mode)
        (js-json-mode . json-ts-mode)
        (go-mode . go-ts-mode)
        (python-mode . python-ts-mode)))

(use-package emmet-mode)
(use-package yaml-mode)
(use-package toml-mode)
(use-package markdown-mode)

;; (use-package rust-mode
;;   :init
;;   (setq rust-mode-treesitter-derive t))

;;   (use-package cargo
;;     :hook (rust-mode . cargo-minor-mode))

(add-to-list 'auto-mode-alist '("/Dockerfile\\'" . dockerfile-ts-mode))

(use-package mix)
(use-package ob-elixir)
(use-package elixir-ts-mode
  :hook (elixir-ts-mode . eglot-ensure)
  (elixir-ts-mode . mix-minor-mode)
  (elixir-ts-mode
   .
   (lambda ()
     (push '(">=" . ?\u2265) prettify-symbols-alist)
     (push '("<=" . ?\u2264) prettify-symbols-alist)
     (push '("!=" . ?\u2260) prettify-symbols-alist)
     (push '("==" . ?\u2A75) prettify-symbols-alist)
     (push '("=~" . ?\u2245) prettify-symbols-alist)
     (push '("<-" . ?\u2190) prettify-symbols-alist)
     (push '("->" . ?\u2192) prettify-symbols-alist)
     (push '("<-" . ?\u2190) prettify-symbols-alist)
     (push '("|>" . ?\u25B7) prettify-symbols-alist)))
  (before-save . eglot-format))

(use-package exunit
  :diminish t
  :bind
  ("C-c e ." . exunit-verify-single)
  ("C-c e b" . exunit-verify)
  ("C-c e u a" . exunit-verify-all-in-umbrella)
  ("C-c e a" . exunit-verify-all)
  ("C-c e l" . exunit-rerun))


;;  (use-package flycheck-elixir
;;    :hook elixir-ts-mode)

(use-package paredit
  :ensure t
  :hook ((emacs-lisp-mode . paredit-mode)
         (ielm-mode . paredit-mode)
         (lisp-mode . paredit-mode)
         (clojure-mode . paredit-mode)
		 (scheme-mode . paredit-mode)
         (eval-expression-minibuffer . paredit-mode)))

(use-package clojure-ts-mode)
(use-package cider)

(use-package geiser)
(use-package ac-geiser
  :hook
  (geiser-repl-mode-hook . ac-geiser-setup)
  (geiser-mode-hook . ac-geiser-setup)
  :config
  (add-to-list 'ac-modes 'geiser-repl-mode))

(use-package elpy
  :init
  (elpy-enable)
  :config
  (setq elpy-rpc-virtualenv-path "~/.config/emacs/pyenv"))

(use-package python-mode)

(setq js-indent-level 2)

(use-package apheleia
  :config
  (apheleia-global-mode 1))

;; (use-package flymake-eslint
;;   :config
;;   (setq flymake-eslint-prefer-json-diagnostics t))
;; (add-to-list 'auto-mode-alist '("\\.tsx\\'" . tsx-ts-mode))

(defun project-find-go-module (dir)
  (when-let* ((root (locate-dominating-file dir "go.mod")))
    (cons 'go-module root)))

(cl-defmethod project-root ((project (head go-module)))
  (cdr project))

(add-hook 'project-find-functions #'project-find-go-module)

(defun df/eglot-format-on-save ()
  "Add `eglot-format-buffer` to `before-save-hook` locally."
  (add-hook 'before-save-hook #'eglot-format-buffer nil 'local))

(add-hook 'go-ts-mode-hook #'df/eglot-format-on-save)

;; frontend
(use-package kirigami
  :commands (kirigami-open-fold
    		 kirigami-open-fold-rec
    		 kirigami-close-fold
    		 kirigami-toggle-fold
    		 kigirami-open-folds
    		 kirigami-close-folds-except-current
    		 kirigami-close-folds)
  :bind
  (("C-c z o" . kirigami-open-fold)
   ("C-c z O" . kirigami-open-fold-rec)
   ("C-c z r" . kirigami-open-folds)
   ("C-c z c" . kirigami-close-fold)
   ("C-c z m" . kirigami-close-folds)
   ("C-c z a" . kirigami-toggle-fold))
  )


(use-package treesit-fold
  :commands (treesit-fold-close
             treesit-fold-close-all
             treesit-fold-open
             treesit-fold-toggle
             treesit-fold-open-all
             treesit-fold-mode
             global-treesit-fold-mode
             treesit-fold-open-recursively
             treesit-fold-line-comment-mode)
  :custom
  (treesit-fold-line-count-show t)
  (treesit-fold-line-count-format " ▼")

  :config
  (set-face-attribute 'treesit-fold-replacement-face nil
                      :foreground "#808080"
                      :box nil
                      :weight 'bold))

;; Systems and General Purpose
(add-hook 'c-ts-mode-hook #'treesit-fold-mode)
(add-hook 'c++-ts-mode-hook #'treesit-fold-mode)
(add-hook 'java-ts-mode-hook #'treesit-fold-mode)
(add-hook 'rust-ts-mode-hook #'treesit-fold-mode)
(add-hook 'go-ts-mode-hook #'treesit-fold-mode)
(add-hook 'ruby-ts-mode-hook #'treesit-fold-mode)
(add-hook 'elixir-ts-mode-hook #'treesit-fold-mode)

;; Web and Frontend
(add-hook 'js-ts-mode-hook #'treesit-fold-mode)
(add-hook 'typescript-ts-mode-hook #'treesit-fold-mode)
(add-hook 'tsx-ts-mode-hook #'treesit-fold-mode)
(add-hook 'css-ts-mode-hook #'treesit-fold-mode)
(add-hook 'html-ts-mode-hook #'treesit-fold-mode)

;; Scripting and Infrastructure
(add-hook 'bash-ts-mode-hook #'treesit-fold-mode)
(add-hook 'cmake-ts-mode-hook #'treesit-fold-mode)
(add-hook 'dockerfile-ts-mode-hook #'treesit-fold-mode)

;; Data and Configuration
(add-hook 'json-ts-mode-hook #'treesit-fold-mode)
(add-hook 'toml-ts-mode-hook #'treesit-fold-mode)

(add-hook 'emacs-lisp-mode-hook #'outline-minor-mode)
(add-hook 'lisp-interaction-mode-hook #'hs-minor-mode) ; scratch
(add-hook 'lisp-mode-hook #'outline-minor-mode)
(add-hook 'conf-mode-hook #'outline-minor-mode)
(add-hook 'markdown-mode-hook #'outline-minor-mode)
(add-hook 'diff-mode-hook #'outline-minor-mode)

(defun get-buffers-matching-mode (mode)
  "Returns a list of buffers where their major-mode is equal to MODE"
  (let ((buffer-mode-matches '()))
    (dolist (buf (buffer-list))
      (with-current-buffer buf
        (when (eq mode major-mode)
          (push buf buffer-mode-matches))))
    buffer-mode-matches))

(defun multi-occur-in-this-mode ()
  "Show all lines matching REGEXP in buffers with this major mode."
  (interactive)
  (multi-occur
   (get-buffers-matching-mode major-mode)
   (car (occur-read-primary-args))))

(keymap-global-set "C-<f2>" 'multi-occur-in-this-mode)

(load-file "~/Projects/elisp/emafig/emafig.el")
(defun use-remote-emafig ()
  "configure emacs to use remote emafig"
  (interactive)
  (setq emafig-token
		(plist-get (nth 0  (auth-source-search :max 1 :machine "figueroa.se")) :emafig-token))
  (setq emafig-host
        "https://figueroa.se"))

(defun use-local-emafig ()
  "configure emafig for local development"
  (interactive)
  (setq emafig-token
        "hltc8L1x6NCusoHqkUJUmmhdHbN8Hwfkzu5XRTKWiEqQym5n")
  (setq emafig-host
        "http://localhost:4000"))

(load-file "~/Projects/elisp/slel/sl.el")
(load-file "~/Projects/elisp/dunst-history/dunst-history.el")
(require 'sl)
(require 'dunst-history)

;; Set default to remote
(use-remote-emafig)

(use-package gptel
  :config
  (setq gptel-default-mode 'markdown-mode))

(setq 
 gptel-model 'gemini-2.5-pro
 gptel-backend (gptel-make-gemini "Gemini"
        		 :key (gemini-key)
        		 :stream t))

(load-file "/home/hubbe/.config/emacs/aistuff.el")
(add-hook 'gptel-post-stream-hook 'gptel-auto-scroll)

(use-package mcp
  :after gptel
  :custom (mcp-hub-servers
  		   `(
			 ("borsdata" . (
							:command "borsdata-mcp"
						    :env (:BORSDATA_API_KEY (borsdata-key))))
			 ("borsdatamcp" . (:command "java"
							   :args ("-jar" "/home/hubbe/Projects/java/borsdatamcp/target/borsdatamcp-1.0-SNAPSHOT-jar-with-dependencies.jar")
							   )))
  :config (require 'mcp-hub)
  :hook (after-init . mcp-hub-start-all-server)))

(use-package gptel-mcp
  :vc (:url "https://github.com/lizqwerscott/gptel-mcp.el")
  :bind (:map gptel-mode-map
              ("C-c m" . gptel-mcp-dispatch)))

(load-file "/home/hubbe/.config/emacs/functions.el")
