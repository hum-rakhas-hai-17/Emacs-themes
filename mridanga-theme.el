;;; mridanga-theme.el --- The Mridanga warm earth theme

;; Author: R4kh4s
;; Version: 0.1
;; Package-Requires: ((emacs "24"))
;; License: GPL-3+

;;; Commentary:
;; Warm parchment background with layered clay and walnut tones.

;;; Code:

(unless (>= emacs-major-version 24)
  (error "The Mridanga theme requires Emacs 24 or later!"))

(deftheme mridanga "The Mridanga warm earth theme")

(let ((background "#ede0d4")     ;; main bg (parchment)
      (background-alt "#e6ccb2")
      (highlight-line "#ddb892")
      (selection "#b08968")
      (line-fg "#9c6644")

      (text "#7f5539")           ;; main readable brown
      (comments "#9c6644")
      (keywords "#7f5539")
      (functions "#7f5539")
      (variables "#9c6644")
      (constants "#b08968")
      (strings "#9c6644")
      (type "#7f5539")
      (builtin "#b08968")

      (warning "#9c6644")
      (error "#a4161a")          ;; subtle red for errors
      (cursor "#7f5539"))

  (custom-theme-set-faces
   'mridanga

   ;; Default
   `(default ((t (:foreground ,text :background ,background))))
   `(cursor ((t (:background ,cursor))))
   `(region ((t (:background ,selection :foreground ,background))))
   `(fringe ((t (:background ,background))))
   `(hl-line ((t (:background ,highlight-line))))

   ;; Line numbers
   `(line-number
     ((t (:inherit default
          :foreground ,line-fg
          :background ,background))))
   `(line-number-current-line
     ((t (:inherit default
          :foreground ,text
          :background ,background
          :weight bold))))

   ;; Font lock
   `(font-lock-keyword-face ((t (:foreground ,keywords :weight bold))))
   `(font-lock-type-face ((t (:foreground ,type))))
   `(font-lock-builtin-face ((t (:foreground ,builtin))))
   `(font-lock-constant-face ((t (:foreground ,constants))))
   `(font-lock-variable-name-face ((t (:foreground ,variables))))
   `(font-lock-function-name-face ((t (:foreground ,functions :weight semi-bold))))
   `(font-lock-string-face ((t (:foreground ,strings))))
   `(font-lock-comment-face ((t (:foreground ,comments :slant italic))))
   `(font-lock-warning-face ((t (:foreground ,warning :weight bold))))

   ;; Compilation
   `(compilation-error ((t (:foreground ,error :weight bold))))
   `(compilation-warning ((t (:foreground ,warning :weight bold))))
   `(compilation-info ((t (:foreground ,comments))))

   ;; Rainbow delimiters (earth gradient)
   `(rainbow-delimiters-depth-1-face ((t (:foreground "#7f5539"))))
   `(rainbow-delimiters-depth-2-face ((t (:foreground "#9c6644"))))
   `(rainbow-delimiters-depth-3-face ((t (:foreground "#b08968"))))
   `(rainbow-delimiters-depth-4-face ((t (:foreground "#ddb892"))))
   `(rainbow-delimiters-depth-5-face ((t (:foreground "#e6ccb2"))))

   ;; Mode line (darker clay band)
   `(mode-line
     ((t (:foreground ,background
          :background ,text
          :box nil
          :weight bold))))

   `(mode-line-inactive
     ((t (:foreground ,text
          :background ,background-alt
          :box nil))))

   `(mode-line-buffer-id
     ((t (:foreground ,background
          :weight bold))))

   ;; Doom modeline compatibility
   `(doom-modeline-project-dir ((t (:weight bold))))
   `(error ((t (:weight normal))))

   ;; Tabs
   `(tab-bar ((t (:background ,background))))
   `(tab-bar-tab
     ((t (:foreground ,background
          :background ,text))))
   `(tab-bar-tab-inactive
     ((t (:foreground ,text
          :background ,background))))
   ))

;;;###autoload
(when (and (boundp 'custom-theme-load-path) load-file-name)
  (add-to-list 'custom-theme-load-path
               (file-name-as-directory (file-name-directory load-file-name))))

(provide-theme 'mridanga)

;;; mridanga-theme.el ends here