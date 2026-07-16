(package-initialize)
(setq package-install-upgrade-built-in t)
(load-file "~/.emacs.d/rc.el")

;; --- macOS Window & Frame Optimization ---
(setq ns-pop-up-frames nil)            ; Open files in existing windows instead of new frames
(setq ns-transparent-titlebar t)       ; Make titlebar color match your chosen Emacs theme
(setq ns-appearance 'dark)             ; Use dark mode native titlebar elements

;; --- Clean Up the Default Interface ---
(setq inhibit-startup-message t)       ; Disable the default splash screen
(tool-bar-mode -1)                     ; Hide the graphic toolbar
(menu-bar-mode 1)                      ; Keep the native macOS top menu bar enabled
(scroll-bar-mode -1)                   ; Disable scrollbars for a cleaner look

;; Hide the title bar for the initial window frame
(add-to-list 'initial-frame-alist '(undecorated . t))

;; Hide the title bar for all subsequent window frames
(add-to-list 'default-frame-alist '(undecorated . t))

;; --- No Backups ---
(setq auto-save-default nil)      ; Stops making #file# auto-save copies
(setq make-backup-files nil)       ; Stops making file~ backup copies
(setq create-lockfiles nil)        ; Stops making .#file lock files

(global-set-key (kbd "M-<up>")    'windmove-up)
(global-set-key (kbd "M-<down>")  'windmove-down)
;(global-set-key (kbd "M-<left>")  'windmove-left)
;(global-set-key (kbd "M-<right>") 'windmove-right)

;; Set default, fixed-pitch, and variable-pitch fonts to JetBrains Mono Nerd Font
;; Size 200 represents 20pt font size. Adjust this number up or down to change scale.
(set-face-attribute 'default nil :font "JetBrainsMono Nerd Font Propo" :height 200)
(set-face-attribute 'fixed-pitch nil :font "JetBrainsMono Nerd Font Propo" :height 200)
(set-face-attribute 'variable-pitch nil :font "JetBrainsMono Nerd Font Propo" :height 200)

;; Line Number
(global-display-line-numbers-mode 1)

;; Open Emacs in a maximized window at startup
(add-to-list 'default-frame-alist '(fullscreen . maximized))

;; ido-mode
(ido-mode 1)
(ido-everywhere 1)

;;(rc/require-theme 'gruber-darker)
(rc/require 'doom-themes)

(rc/require 'smex)
(global-set-key (kbd "M-x") 'smex)
(global-set-key (kbd "C-c C-c M-x") 'execute-extended-command)

(rc/require 'company)
(global-company-mode)

;;multiple-cursors
(rc/require 'multiple-cursors)
(global-set-key (kbd "C-S-c C-S-c") 'mc/edit-lines)
(global-set-key (kbd "C->")         'mc/mark-next-like-this)
(global-set-key (kbd "C-<")         'mc/mark-previous-like-this)
(global-set-key (kbd "C-c m a")     'mc/mark-all-like-this)
(global-set-key (kbd "C-\"")        'mc/skip-to-next-like-this)
(global-set-key (kbd "C-:")         'mc/skip-to-previous-like-this)

;; languages
(rc/require 'go-mode)
(rc/require 'rust-mode)

(add-hook 'go-mode-hook
          (lambda ()
            (setq tab-width 4)))

(add-hook 'compilation-filter-hook #'ansi-color-compilation-filter)

(add-to-list 'load-path (expand-file-name "~/.emacs.d/lisp/"))

(require 'odin-mode)

;; simpc-mode (tsoding)
(require 'simpc-mode)
;; Automatically enabling simpc-mode on files with extensions like .h, .c, .cpp, .hpp
(add-to-list 'auto-mode-alist '("\\.[hc]\\(pp\\)?\\'" . simpc-mode))

(add-to-list 'auto-mode-alist '("\\.odin\\'" . odin-mode))
;; Custom stuff created by Emacs
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(custom-enabled-themes '(doom-sourcerer))
 '(custom-safe-themes
   '("0d2c5679b6d087686dcfd4d7e57ed8e8aedcccc7f1a478cd69704c02e4ee36fe"
     default))
 '(package-selected-packages
   '(compat dash dash-functional editorconfig eglot eldoc erc faceup
	    flymake go-mode gruber-darker-theme idlwave jsonrpc
	    multiple-cursors org peg project python rust-mode smex
	    track-changes tramp transient verilog-mode which-key
	    window-tool-bar)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
