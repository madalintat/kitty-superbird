# kitty-superbird

Kitty terminal config matching the [nvim-superbird](https://github.com/your-username/nvim-superbird) aesthetic. Tokyo Night colors, JetBrains Mono Nerd Font, vim-style keybindings throughout.

## Install

```bash
git clone https://github.com/your-username/kitty-superbird.git
cd kitty-superbird
./install.sh
```

Installs kitty if missing, downloads JetBrains Mono Nerd Font, backs up any existing config, and drops `kitty.conf` into `~/.config/kitty/`. Reload with `ctrl+shift+f5` or restart kitty.

---

## Theme

Tokyo Night — exact same palette as nvim-superbird.

| Element | Color |
|---------|-------|
| Background | `#011628` |
| Foreground | `#CBE0F0` |
| Active tab | `#65D1FF` on `#011628` |
| Active border | `#547998` |
| Selection | `#275378` |
| Cursor | `#65D1FF` |

---

## Keybindings

`kitty_mod` = `ctrl+shift`

### Splits & Windows

| Key | Action |
|-----|--------|
| `kitty_mod+v` | Vertical split |
| `kitty_mod+s` | Horizontal split |
| `ctrl+h/j/k/l` | Navigate splits (like nvim) |
| `alt+h/j/k/l` | Resize splits |
| `kitty_mod+shift+h/j/k/l` | Move window in direction |
| `kitty_mod+x` | Close window |
| `kitty_mod+m` | Toggle maximize (stack layout) |
| `kitty_mod+,` | Cycle layouts (tall → fat → grid → stack) |

### Tabs

| Key | Action |
|-----|--------|
| `kitty_mod+t` | New tab (same cwd) |
| `kitty_mod+w` | Close tab |
| `kitty_mod+l` / `kitty_mod+right` | Next tab |
| `kitty_mod+h` / `kitty_mod+left` | Previous tab |
| `kitty_mod+1–9` | Jump to tab by number |
| `kitty_mod+r` | Rename tab |

### Scrollback (vim navigation)

| Key | Action |
|-----|--------|
| `kitty_mod+h` | Open scrollback in nvim — full `j/k/gg/G//` search, `q` to quit |
| `ctrl+u` | Page up |
| `ctrl+d` | Page down |
| `alt+j` / `alt+k` | Scroll line down / up |
| `kitty_mod+g` | Jump to previous prompt |
| `kitty_mod+shift+g` | Jump to next prompt |

### Hints (grab text without mouse)

| Key | Action |
|-----|--------|
| `kitty_mod+o` | Open URL under cursor |
| `kitty_mod+p` | Copy file path to clipboard |
| `kitty_mod+y` | Copy any word to clipboard |

### Font & Misc

| Key | Action |
|-----|--------|
| `kitty_mod+=` / `kitty_mod+-` | Font size up / down |
| `kitty_mod+0` | Reset font size |
| `kitty_mod+c` / `kitty_mod+v` | Copy / paste |
| `kitty_mod+f5` | Reload config |
| `kitty_mod+f2` | Edit config in nvim |
| `kitty_mod+n` | New OS window (same cwd) |

---

## Layouts

Cycle with `kitty_mod+,`

- **tall** — one main pane left, stack on right
- **fat** — one main pane top, stack on bottom
- **grid** — equal grid
- **stack** — fullscreen one at a time (like vim maximize)
- **splits** — free splits

---

## Requirements

- kitty >= 0.26
- A terminal that supports true color
- JetBrains Mono Nerd Font (installed automatically by `install.sh`)
