;;; moksha-theme.el --- The Moksha color theme

;; Author: R4kh4s
;; Version: 0.1
;; Package-Requires: ((emacs "24"))
;; License: GPL-3+

;;; Commentary:
;; Deep transcendental purple theme with layered violet radiance.

;;; Code:

(unless (>= emacs-major-version 24)
  (error "The Moksha theme requires Emacs 24 or later!"))

(deftheme moksha "The Moksha color theme")

(let ((background "#10002b")   ;; main bg
      (background-alt "#240046")
      (highlight-line "#3c096c")
      (selection "#5a189a")
      (line-fg "#7b2cbf")

      (text "#e0aaff")
      (comments "#7b2cbf")
      (keywords "#c77dff")
      (functions "#e0aaff")
      (variables "#c77dff")
      (constants "#9d4edd")
      (strings "#e0aaff")
      (type "#c77dff")
      (builtin "#9d4edd")

      (warning "#c77dff")
      (error "#ff4d6d")

      (cursor "#e0aaff"))

  (custom-theme-set-faces
   'moksha

   ;; Default
   `(default ((t (:foreground ,text :background ,background))))
   `(cursor ((t (:background ,cursor))))
   `(region ((t (:background ,selection))))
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
   `(compilation-info ((t (:foreground ,constants))))

   ;; Rainbow delimiters (ascending violet spectrum)
   `(rainbow-delimiters-depth-1-face ((t (:foreground "#e0aaff"))))
   `(rainbow-delimiters-depth-2-face ((t (:foreground "#c77dff"))))
   `(rainbow-delimiters-depth-3-face ((t (:foreground "#9d4edd"))))
   `(rainbow-delimiters-depth-4-face ((t (:foreground "#7b2cbf"))))
   `(rainbow-delimiters-depth-5-face ((t (:foreground "#5a189a"))))

   ;; Mode Line
	`(mode-line
	((t (:foreground ,text
       :background ,highlight-line   ;; #3c096c
       :box nil
       :weight bold))))

	`(mode-line-inactive
	((t (:foreground ,comments
       :background ,background
       :box nil))))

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

(provide-theme 'moksha)

;;; moksha-theme.el ends here