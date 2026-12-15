;;; $DOOMDIR/config.el -*- lexical-binding: t; -*-

;; Start emacs maximized
(push '(fullscreen . maximized) default-frame-alist)

(setq doom-theme 'doom-one)

(setq display-line-numbers-type `visual)

;; Enable line numbers everywhere
(global-display-line-numbers-mode 1)

;; Set line numbers in magit
(setq magit-section-disable-line-numbers nil)

;; Diable line numbers in pdf-view-mode
(add-hook! pdf-view-mode
  (lambda () (display-line-numbers-mode -1)))

(after! corfu
  (setq corfu-auto t
        corfu-auto-delay 0.0
        corfu-auto-prefix 1))

;; Keep only one Dired buffer when moving into or out of directories
(setq dired-kill-when-opening-new-dired-buffer t)

;; Custom hide-detials-mode for dired
(defun my/enable-dired-hide-details (&rest _)
  (dolist (buf (list (current-buffer) (window-buffer (selected-window))))
    (when (buffer-live-p buf)
      (with-current-buffer buf
        (when (and (derived-mode-p 'dired-mode)
                   (not dired-hide-details-mode))
          (dired-hide-details-mode 1))))))

(add-hook 'dired-mode-hook #'my/enable-dired-hide-details)
(add-hook 'window-buffer-change-functions #'my/enable-dired-hide-details)

;(setq org-directory "~/data/emacs/org/")

;; Make org-latex-preview crisper in high-DPI screens
(setq org-latex-create-formula-image-program 'dvisvgm)

;; Load latex previes by default in org-mode
(after! org (setq org-startup-with-latex-preview t))

;; Scale the latex preview fragments in org-mode
(after! org (plist-put org-format-latex-options :scale 1.0))

;; Setting up the path for notes
;(setq org-roam-directory (file-truename "~/data/library/notes/"))

;; Setting up note templates for org-roam
;(setq org-roam-capture-templates
;      '(("d" "default" plain
;         "%?"
;         :target
;         (file+head
;          "${slug}.org"
;          "#+title: ${title}\n#+created: %U\n\n")
;         :unnarrowed t)
;        ("n" "literature note" plain
;         "%?"
;         :target
;         (file+head
;          "%(expand-file-name (or citar-org-roam-subdir \"\") org-roam-directory)/${citar-citekey}.org"
;          "#+title: ${note-title}\n#+filetags: :bib:\n#+authors: ${citar-author}\n#+created: %U\n\n* AI Summary\n")
;         :unnarrowed t)))

(use-package! websocket
    :after org-roam)

(use-package! org-roam-ui
    :after org-roam ;; or :after org
    ;;  Normally we'd recommend hooking orui after org-roam, but since org-roam does not have
    ;;  a hookable mode anymore, you're advised to pick something yourself
    ;;  if you don't care about startup time, use
    ;;  :hook (after-init . org-roam-ui-mode)
    :config
    (setq org-roam-ui-sync-theme t
          org-roam-ui-follow t
          org-roam-ui-update-on-save t
          org-roam-ui-open-on-start t))

;(use-package! citar-org-roam
;  :config
;  ;; Literature note title
;  (setq citar-org-roam-note-title-template "${title} - (${year})")
;
;  ;; Use the literature note template from org-roam
;  (setq citar-org-roam-capture-template-key "n"))

;; Highlight while inserting note
(setq org-noter-highlight-selected-text t)

;; Setting up paths for citar
;(setq citar-bibliography '("~/data/library/literature/literature.bib")
;      citar-library-paths '("~/data/library/literature/")
;      citar-notes-paths '("~/data/library/notes/"))

;; Setting pdf-tools as the default pdf for latex
(setq +latex-viewers '(pdf-tools))
