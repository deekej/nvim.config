# Neovim IDE Configuration

A fast, stable, security-conscious Neovim (0.12+) configuration designed as a full-featured terminal IDE. Built for infrastructure, automation, systems, and Python/C/C++ development without bloated distributions or AI plugins.

## Design Goals

- **Security first:** Swap, backup, and undo files live in RAM-backed `$XDG_RUNTIME_DIR` (`tmpfs`, `0700`) and are wiped on reboot. Sensitive files (vaults, keys, `.env`, container auth, password-store buffers) disable persistence, ShaDa, and clipboard sync before read.
- **Stability over churn:** Proven plugins pinned via `lazy-lock.json`. Native Neovim 0.12 LSP (`vim.lsp.config` / `vim.lsp.enable`) using system-managed binaries instead of duplicated toolchains.
- **Non-intrusive workflow:** Manual-only completion (`<S-Space>`), manual formatting (`<Leader>cf`), and manual inline git blame toggle (`<Leader>gb`).
- **Leader key:** `<C-Space>` (local leader: `\`).

## Installed Plugins

| Category | Plugins |
|---|---|
| **Plugin Manager** | `folke/lazy.nvim` |
| **UI & Core** | `rebelot/kanagawa.nvim`, `nvim-lualine/lualine.nvim`, `nvim-mini/mini.icons`, `folke/snacks.nvim` (`lazygit` only), `isak102/ghostty.nvim`, `0xferrous/ansi.nvim` |
| **Files & Projects** | `nvim-neo-tree/neo-tree.nvim`, `DrKJeff16/project.nvim` |
| **Search & Editing** | `ibhagwan/fzf-lua`, `MagicDuck/grug-far.nvim`, `nvim-mini/mini.align`, `nvim-mini/mini.pairs` |
| **Git** | `lewis6991/gitsigns.nvim`, `snacks.lazygit` |
| **LSP, Completion, Lint & Format** | `neovim/nvim-lspconfig`, `b0o/SchemaStore.nvim`, `saghen/blink.cmp`, `stevearc/conform.nvim`, `mfussenegger/nvim-lint` |
| **Syntax & Domain** | `romus204/tree-sitter-manager.nvim`, `pearofducks/ansible-vim`, `eyebrowkang/ansible-vault.nvim`, `MeanderingProgrammer/render-markdown.nvim`, `hat0uma/csvview.nvim`, `mistweaverco/kulala.nvim` |

## Prerequisites

- **OS:** Linux (tested on Fedora with Ghostty and Nerd Fonts)
- **Neovim:** `0.12+`
- **Package managers:** `dnf`, `uv`, `cargo` and `pnpm` (with `~/.local/bin` and `PNPM_HOME` in `PATH`)

## Installation

Run these commands in order:

1. Back up any existing Neovim configuration
```bash
mv ~/.config/nvim ~/.config/nvim.bak 2>/dev/null || true
```

2. Clone this repository
```bash
git clone <YOUR_REPO_URL> ~/.config/nvim
```

3. Install external LSPs, linters, formatters, and CLI dependencies
  * OPTIONAL: Pass `--dry-run` to preview, or `--skif-dnf` inside restricted containers.
```bash
uv run ~/.config/nvim/scripts/install_deps.py
```

4. Launch Neovim (lazy.nvim bootstraps and installs plugins automatically)
```bash
nvim
```

5. Inside Neovim, verify the installation:
```vim
:TSManager
:checkhealth
```

## Documentation

* [`SHORTCUTS.md`](https://github.com/deekej/nvim.config/blob/main/SHORTCUTS.md) — Complete keybinding reference (custom shortcuts and per-plugin bindings).
* [`ARCHITECTURE.md`](https://github.com/deekej/nvim.config/blob/main/ARCHITECTURE.md) — Configuration structure, tool ownership, and maintenance caveats.
