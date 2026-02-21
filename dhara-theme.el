;;; dhara-theme.el --- The Dhara warm dark earth theme

;; Author: R4kh4s
;; Version: 0.1
;; Package-Requires: ((emacs "24"))
;; License: GPL-3+

;;; Commentary:
;; Deep roasted earth theme with warm clay highlights.

;;; Code:

(unless (>= emacs-major-version 24)
  (error "The Dhara theme requires Emacs 24 or later!"))

(deftheme dhara "The Dhara warm dark earth theme")

(let ((background "#2b1d14")       ;; deep earth
      (background-alt "#3a281c")
      (highlight-line "#4a3324")
      (selection "#7f5539")

      (text "#ddb892")
      (comments "#9c6644")
      (keywords "#e6ccb2")
      (functions "#ddb892")
      (variables "#b08968")
      (constants "#ddb892")
      (strings "#ede0d4")
      (type "#e6ccb2")
      (builtin "#b08968")

      (warning "#ddb892")
      (error "#d00000")
      (cursor "#ede0d4"))

  (custom-theme-set-faces
   'dhara

   ;; Default
   `(default ((t (:foreground ,text :background ,background))))
   `(cursor ((t (:background ,cursor))))
   `(region ((t (:background ,selection :foreground ,background))))
   `(fringe ((t (:background ,background))))
   `(hl-line ((t (:background ,highlight-line))))

   ;; Line numbers
   `(line-number
     ((t (:inherit default
          :foreground ,comments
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

   ;; Rainbow delimiters (warm gradient)
   `(rainbow-delimiters-depth-1-face ((t (:foreground "#ddb892"))))
   `(rainbow-delimiters-depth-2-face ((t (:foreground "#b08968"))))
   `(rainbow-delimiters-depth-3-face ((t (:foreground "#9c6644"))))
   `(rainbow-delimiters-depth-4-face ((t (:foreground "#e6ccb2"))))
   `(rainbow-delimiters-depth-5-face ((t (:foreground "#ede0d4"))))

   ;; Mode line (dark band)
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

(provide-theme 'dhara)

;;; dhara-theme.el ends here