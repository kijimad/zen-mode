Emacs minor mode for comfortable reading. Increases text size and centers buffer content for a distraction-free experience.

## Requirements

- [visual-fill-column](https://codeberg.org/joostkremers/visual-fill-column)

## Installation

### straight.el

```elisp
(use-package zen-mode
  :straight (:host github :repo "kijimad/zen-mode"))
```

## Usage

```elisp
;; Toggle in current buffer
M-x zen-mode

;; Enable globally
M-x global-zen-mode
```
