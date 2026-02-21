;;; shilaras-theme.el --- — Essence of stone

;; Author: R4kh4s
;; Version: 0.1
;; Package-Requires: ((emacs "24"))
;; License: GPL-3+

;;; Commentary:
;; (Shilāras)
;; A calm slate-gray theme with warm earth accents.
;; Grounded, minimal, and distraction-free.

;;; Code:

(unless (>= emacs-major-version 24)
  (error "The Shilaras theme requires Emacs 24 or later!"))

(deftheme shilaras
  " — Essence of stone")

(let ((background "#212529")
      (background-alt "#343a40")
      (highlight-line "#495057")
      (selection "#6c757d")

      (text "#adb5bd")
      (text-bright "#dee2e6")
      (comments "#6c757d")

      (keywords "#936639")      ;; warm brown accent
      (functions "#ced4da")
      (variables "#bcbd8b")     ;; muted olive accent
      (constants "#ced4da")
      (strings "#e9ecef")
      (type "#bcbd8b")
      (builtin "#936639")

      (warning "#bcbd8b")
      (error "#c1121f")
      (cursor "#f8f9fa"))

  (custom-theme-set-faces
   'shilaras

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
          :foreground ,text-bright
          :background ,background
          :weight bold))))

   ;; Font Lock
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
   `(compilation-info ((t (:foreground ,text))))

   ;; Rainbow Delimiters
   `(rainbow-delimiters-depth-1-face ((t (:foreground "#ced4da"))))
   `(rainbow-delimiters-depth-2-face ((t (:foreground "#adb5bd"))))
   `(rainbow-delimiters-depth-3-face ((t (:foreground "#bcbd8b"))))
   `(rainbow-delimiters-depth-4-face ((t (:foreground "#936639"))))
   `(rainbow-delimiters-depth-5-face ((t (:foreground "#dee2e6"))))

   ;; Mode Line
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
               (file-name-as-directory
                (file-name-directory load-file-name))))

(provide-theme 'shilaras)

;;; shilaras-theme.el ends here