# Neovim Shortcuts Reference

**Leader Key:** `<C-Space>` (`Ctrl + Space`)  
**Local Leader:** `\`

---

## Custom Shortcuts

| Shortcut | Mode | Action |
|---|---|---|
| `<Esc><Esc>` | Normal, Visual | Clear search highlight (`:nohlsearch`) |
| `<S-Tab>` | Insert | Insert literal `TAB` character |
| `<C-Backspace>` | Normal, Insert | Act as `Delete` |
| `<C-S-Backspace>` | Normal, Insert | Hungry delete whitespace to previous word |
| `<C-Del>` | Normal, Insert | Strip all trailing whitespace in file |
| `gf` | Normal | Open file under cursor in a new tab |
| `<S-Up>` / `<S-Down>` | Normal, Visual, Insert | Scroll half-page up / down |
| `<F2>` / `<S-F2>` | Normal, Insert | Run shell command / run silently |
| `<F4>` / `<S-F4>` / `<C-F4>` | Normal, Insert | New tab / open path in tab / close tab |
| `<C-S-Left>` / `<C-S-Right>` | Normal, Insert | Previous / next tab |
| `<C-S-Up>` / `<C-S-Down>` | Normal, Insert | First / last tab |
| `<F10>` / `<F11>` | Normal, Insert | Move current tab left / right |
| `<A-S-I>` / `<A-S-O>` | Normal | Vertical split / horizontal split |
| `<A-Arrows>` | Normal, Insert | Move between windows |
| `<C-F1>` / `<C-F2>` / `<C-F3>` | Normal, Insert | Set tab width to 2 / 4 / 8 spaces |
| `<F5>` | Normal, Insert | Toggle Light/Dark (`kanagawa-lotus` / `kanagawa-wave`) |
| `<F6>` / `<F7>` / `<F8>` | Normal, Insert | Kanagawa Lotus (Light) / Wave (Dark) / Dragon (High-Contrast) |
| `<F9>` | Normal, Insert | Toggle clipboard (`unnamed` vs `unnamedplus`) |
| `<F12>` | Normal, Insert | Display registers |
| `<C-Home>` | Normal | Inspect highlight / Tree-sitter group under cursor |

---

## neo-tree.nvim

| Shortcut | Mode | Action |
|---|---|---|
| `<C-n>` | Normal | Toggle Neo-tree sidebar |
| `<CR>` / `l` | Neo-tree | Open file / expand folder |
| `a` / `d` / `r` | Neo-tree | Add / delete / rename file or folder |
| `H` | Neo-tree | Toggle hidden files |
| `s` / `S` | Neo-tree | Open in vertical / horizontal split |
| `t` | Neo-tree | Open in new tab |
| `gx` | Neo-tree | Open selected file or folder in external default app |

---

## fzf-lua

| Shortcut | Mode | Action |
|---|---|---|
| `<F3>` / `<Leader>ff` | Normal | Find files |
| `<Leader>fg` | Normal | Live grep across project |
| `<Leader>fw` | Normal | Grep word under cursor |
| `<Leader>fb` | Normal | Switch open buffers |
| `<Leader>fr` | Normal | Recently opened files |
| `<Leader>fs` | Normal | LSP document symbols |

---

## project.nvim

| Shortcut | Mode | Action |
|---|---|---|
| `<Leader>fp` | Normal | Open project picker (`:Project`) |

---

## grug-far.nvim

| Shortcut | Mode | Action |
|---|---|---|
| `<Leader>sr` | Normal | Open cross-file search and replace |
| `<Leader>sw` | Normal | Search/replace word under cursor |

---

## snacks.nvim (Lazygit)

| Shortcut | Mode | Action |
|---|---|---|
| `<Leader>gg` | Normal | Open Lazygit |
| `<Leader>gl` | Normal | Open Lazygit log for current file |

---

## gitsigns.nvim

| Shortcut | Mode | Action |
|---|---|---|
| `]c` / `[c` | Normal | Jump to next / previous git hunk |
| `<Leader>gb` | Normal | Toggle inline git blame for current line |
| `<Leader>gp` | Normal | Preview hunk diff |
| `<Leader>gs` / `<Leader>gr` | Normal | Stage / reset hunk |
| `<Leader>gd` | Normal | Diff current file |

---

## blink.cmp

| Shortcut | Mode | Action |
|---|---|---|
| `<S-Space>` | Insert | Manually trigger completion menu |
| `<C-n>` / `<C-p>` | Insert (menu) | Next / previous completion item |
| `<C-y>` | Insert (menu) | Accept selected completion |
| `<C-e>` | Insert (menu) | Close completion menu |

---

## LSP (Neovim 0.12 Native)

| Shortcut | Mode | Action |
|---|---|---|
| `gd` / `gD` | Normal | Go to definition / declaration |
| `gr` / `gi` | Normal | List references / go to implementation |
| `K` | Normal | Hover documentation |
| `<Leader>rn` | Normal | Rename symbol across workspace |
| `<Leader>ca` | Normal, Visual | Code actions |
| `<Leader>d` | Normal | Open diagnostic float for current line |
| `[d` / `]d` | Normal | Jump to previous / next diagnostic |

---

## conform.nvim

| Shortcut | Mode | Action |
|---|---|---|
| `<Leader>cf` | Normal, Visual | Format buffer or visual selection |

---

## mini.align

| Shortcut | Mode | Action |
|---|---|---|
| `ga` | Normal, Visual | Align text (operator) |
| `gA` | Normal, Visual | Align text with interactive live preview |

---

## render-markdown.nvim

| Shortcut | Mode | Action |
|---|---|---|
| `<Leader>um` | Normal | Toggle rendered Markdown view |

---

## csvview.nvim

| Shortcut | Mode | Action |
|---|---|---|
| `<Leader>uc` | Normal | Toggle tabular CSV view |
| `vif` / `vaf` | Normal | Select inner / outer CSV field |

---

## ansi.nvim

| Shortcut | Mode | Action |
|---|---|---|
| `<Leader>ua` | Normal | Toggle ANSI escape code color rendering |

---

## ansible-vault.nvim

| Shortcut | Mode | Action |
|---|---|---|
| `<Leader>ve` | Normal | Encrypt current file/selection with Ansible Vault |
| `<Leader>vd` | Normal | Decrypt current file/selection with Ansible Vault |

---

## kulala.nvim

| Shortcut | Mode | Action |
|---|---|---|
| `<Leader>Rs` | Normal (`.http`/`.rest`) | Send HTTP request under cursor |
| `<Leader>Ra` | Normal (`.http`/`.rest`) | Send all HTTP requests in file |
| `<Leader>Rb` | Normal (`.http`/`.rest`) | Open HTTP scratchpad |
