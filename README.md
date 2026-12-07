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

## Installed Plugins & Capabilities

### Plugin Manager
- **`folke/lazy.nvim`** — Declarative plugin manager with lazy-loading (`ft`, `cmd`, `keys`, `event`), startup profiling (`:Lazy`), and reproducible version pinning via `lazy-lock.json`.

### UI & Core
- **`rebelot/kanagawa.nvim`** — Colorscheme providing light (`kanagawa-lotus`), dark (`kanagawa-wave`), and high-contrast dark (`kanagawa-dragon`) variants toggled via `<F5>`–`<F8>`.
- **`nvim-lualine/lualine.nvim`** — Global Powerline-style statusline showing mode, Git branch/diff, diagnostics, filetype, encoding, and cursor position.
- **`nvim-mini/mini.icons`** — Lightweight file and filetype icon provider with a compatibility shim (`nvim-web-devicons`) for Neo-tree, lualine, and fzf-lua.
- **`folke/snacks.nvim`** — Modular utility suite configured with only two active features (all other modules disabled):
  - **`snacks.lazygit`** — Opens the `lazygit` TUI inside a floating terminal (`<Leader>gg`, `<Leader>gl`).
  - **`snacks.image`** — Renders image files (`png`, `jpg`, `webp`, etc.) and inline Markdown images inside Ghostty using the Kitty graphics protocol.
- **`isak102/ghostty.nvim`** — Validates Ghostty terminal configuration files automatically on save.
- **`0xferrous/ansi.nvim`** — Conceals raw ANSI escape sequences and renders terminal colors in log buffers (`<Leader>ua`, `:AnsiToggle`), auto-enabling on piped `stdin`.

### Files & Projects
- **`nvim-neo-tree/neo-tree.nvim`** — Sidebar filesystem explorer (`<C-n>`) with Git status indicators, hidden file visibility, and node-aware external file opening (`gx`). Includes dependencies `nvim-lua/plenary.nvim` and `MunifTanjim/nui.nvim`.
- **`DrKJeff16/project.nvim`** — Detects project roots (`.git`, `pyproject.toml`, `Makefile`, `ansible.cfg`, LSP), updates the working directory, and integrates with `fzf-lua` (`<Leader>fp`) for switching repositories.

### Search & Editing
- **`ibhagwan/fzf-lua`** — Fuzzy finder powered by `fzf`, `ripgrep`, and `fd` for files (`<F3>`, `<Leader>ff`), live grep (`<Leader>fg`), word grep (`<Leader>fw`), buffers (`<Leader>fb`), recent files (`<Leader>fr`), and LSP symbols (`<Leader>fs`).
- **`MagicDuck/grug-far.nvim`** — Interactive multi-file search-and-replace UI (`<Leader>sr`, `<Leader>sw`) with regex support and live diff preview.
- **`nvim-mini/mini.align`** — Interactive text and column alignment operator (`ga` to align, `gA` for live preview) for tables, assignments, and YAML blocks.
- **`nvim-mini/mini.pairs`** — Lightweight automatic bracket and quote pairing in Insert mode.

### Git
- **`lewis6991/gitsigns.nvim`** — Displays gutter signs for added/modified/deleted lines, hunk navigation (`]c` / `[c`), hunk staging/resetting/previewing (`<Leader>gs`, `<Leader>gr`, `<Leader>gp`), and manual inline line blame toggle (`<Leader>gb`).

### LSP, Completion, Lint & Format
- **`neovim/nvim-lspconfig`** — Upstream server definitions paired with Neovim 0.12 native `vim.lsp.config()` and `vim.lsp.enable()` for `ruff`, `basedpyright`, `bashls`, `ansiblels`, `yamlls`, `jsonls`, `taplo`, and `clangd`.
- **`b0o/SchemaStore.nvim`** — Provides JSON and YAML schema catalogs to `jsonls` and `yamlls` for validation and completion.
- **`saghen/blink.cmp`** — Fast Rust-backed completion engine configured for manual-only popup triggering (`<S-Space>`) using LSP, file path, and buffer sources.
- **`stevearc/conform.nvim`** — Manual code formatter (`<Leader>cf`) running `ruff_format`, `ruff_organize_imports`, `shfmt`, and `clang-format` with LSP fallback.
- **`mfussenegger/nvim-lint`** — Asynchronous linter runner executing `yamllint` on plain YAML files and `rpmlint` on RPM `.spec` files.

### Syntax & Domain Tools
- **`romus204/tree-sitter-manager.nvim`** — Installs and manages Tree-sitter parsers (`:TSManager`) and syntax highlighting queries across C, C++, Assembly, Python, Bash, YAML, JSON, TOML, LaTeX, Makefiles, and Markdown.
- **`pearofducks/ansible-vim`** — Detects `yaml.ansible` filetypes and provides Ansible/Jinja2 syntax highlighting and indentation rules.
- **`eyebrowkang/ansible-vault.nvim`** — Encrypts and decrypts Ansible Vault files or selections (`<Leader>ve`, `<Leader>vd`) via the `ansible-vault` CLI.
- **`MeanderingProgrammer/render-markdown.nvim`** — Renders formatted headings, tables, checkboxes, and code blocks inline inside Markdown buffers (`<Leader>um`).
- **`hat0uma/csvview.nvim`** — Renders CSV and TSV files as aligned bordered columns (`<Leader>uc`) with field text objects (`vif` / `vaf`).
- **`mistweaverco/kulala.nvim`** — Executes and inspects HTTP/REST requests directly from `.http` and `.rest` files (`<Leader>Rs`, `<Leader>Ra`, `<Leader>Rb`).
