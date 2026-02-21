;;; assam-chai-theme.el --- The Assam chai color theme

;; Author: R4kh4s
;; Version: 0.1
;; Package-Requires: ((emacs "24"))
;; License: GPL-3+

;;; Commentary:
;; Deep Assam green theme with soft layered tea tones.

;;; Code:

(unless (>= emacs-major-version 24)
  (error "The Assam chai theme requires Emacs 24 or later!"))

(deftheme assam-chai "The Assam chai color theme")

(let ((background "#062329")   
      (selection  "#388E3C")   
      (text       "#C8E6C9")   
      (comments   "#F4A460")   
      (keywords   "#A5D6A7")
      (functions  "#C8E6C9")
      (variables  "#A5D6A7")
      (constants  "#81C784")
      (strings    "#F4F1BB")   
      (type       "#A5D6A7")
      (builtin    "#81C784")
      (warning    "#FFD54F")
      (error      "#FF5252")
      (highlight-line "#004D40")
      (line-fg "#388E3C ")
      (cursor "#C8E6C9"))

  (custom-theme-set-faces
   'assam-chai

   ;; Default
   `(default ((t (:foreground ,text :background ,background))))
   `(cursor ((t (:background ,cursor))))
   `(region ((t (:background ,selection))))
   `(fringe ((t (:background ,background))))
   `(hl-line ((t (:background ,highlight-line))))

   ;; Line numbers (inherits for zoom scaling)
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

   ;; Rainbow delimiters (rotating greens)
   `(rainbow-delimiters-depth-1-face ((t (:foreground "#C8E6C9"))))
   `(rainbow-delimiters-depth-2-face ((t (:foreground "#A5D6A7"))))
   `(rainbow-delimiters-depth-3-face ((t (:foreground "#81C784"))))
   `(rainbow-delimiters-depth-4-face ((t (:foreground "#4CAF50"))))
   `(rainbow-delimiters-depth-5-face ((t (:foreground "#388E3C"))))

   ;; ============================================
   ;; Doom-friendly Mode Line (your highlighted section)
   ;; ============================================

   `(mode-line
     ((t (:foreground ,background
          :background ,text
          :box nil
          :weight bold))))

   `(mode-line-inactive
     ((t (:foreground ,text
          :background ,highlight-line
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

(provide-theme 'assam-chai)

;;; assam-chai-theme.el ends here