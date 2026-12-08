# Neovim Configuration Architecture & Maintenance Guide

Reference for orienting yourself when returning to update or debug this configuration.

## Directory Layout
```text
~/.config/nvim/
├── init.lua                    # Leader key, netrw disable, lazy.nvim bootstrap, module imports
├── lazy-lock.json              # Pinned plugin revisions (tracked in git)
├── lua/
│   ├── config/
│   │   ├── options.lua         # Core Vim/Neovim options + RAM-backed state dirs + disabled legacy options
│   │   ├── autocmds.lua        # Filetype rules, cursor restore, sensitive-file lockdown
│   │   ├── keymaps.lua         # Custom keymaps + disabled legacy keymaps
│   │   ├── theme.lua           # GNOME Dark Style sync & daytime theme persistence
│   │   ├── lsp.lua             # Native Neovim 0.12 vim.lsp.config / vim.lsp.enable + LspAttach maps
│   │   └── local.lua           # (Gitignored) Machine-specific / private overrides
│   └── plugins/
│       ├── ui.lua              # kanagawa, lualine, mini.icons, snacks (lazygit only), ghostty, ansi
│       ├── editor.lua          # neo-tree, project.nvim, fzf-lua, grug-far, mini.align, mini.pairs
│       ├── git.lua             # gitsigns
│       ├── coding.lua          # lspconfig, SchemaStore, blink.cmp, conform, nvim-lint
│       └── syntax.lua          # tree-sitter-manager, ansible-vim, ansible-vault, render-markdown, csvview, kulala
├── scripts/
│   └── install_deps.py         # uv script to install RPM, uv tool, pnpm, and taplo dependencies
├── SHORTCUTS.md                # Keymap cheatsheet
├── ARCHITECTURE.md             # This file
├── AGENTS.md                   # Instructions for local AI coding agents
└── README.md                   # Public overview and install steps
```

## How Components Are Managed

| Layer | Manager | Notes |
| --- | --- | --- |
| **Plugins** | `folke/lazy.nvim` | Declarative specs in `lua/plugins/*.lua`. `rocks.enabled = false` (no luarocks). Versions locked in `lazy-lock.json`. |
| **LSP Servers** | System (`dnf`, `uv tool`, `pnpm`, `~/.local/bin`) | Configured via Neovim 0.12 native `vim.lsp.config()` + `vim.lsp.enable()` in `lua/config/lsp.lua`. `nvim-lspconfig` supplies upstream server definitions only. No Mason. |
| **Formatting** | `conform.nvim` | Manual trigger only (`<Leader>cf`). Uses `ruff_format`, `ruff_organize_imports`, `shfmt`, `clang-format`, with LSP fallback. |
| **Linting** | `nvim-lint` + LSPs | `nvim-lint` runs `yamllint` (plain YAML) and `rpmlint` (`.spec`). Python (`ruff`), Bash (`bashls` -> `shellcheck`), and Ansible (`ansiblels` -> `ansible-lint` + `yamllint`) lint via LSP. |
| **Tree-sitter** | `tree-sitter-manager.nvim` | Managed via `:TSManager`. Requires system `tree-sitter-cli`, `git`, and `gcc`. |
| **State & Security** | `$XDG_RUNTIME_DIR/nvim` | `swap`, `backup`, and `undo` live in systemd `tmpfs` (`0700`, wiped on reboot). `SensitiveFiles` augroup in `autocmds.lua` disables persistence and clipboard on `BufReadPre`. |

## Important Caveats & Lessons Learned

1. **`<C-Space>` as `<Leader>`:** Must be set via `vim.g.mapleader = vim.keycode("<C-Space>")` at the very top of `init.lua` before `lazy.nvim` or keymaps load. `blink.cmp` binds `<C-Space>` by default, so it is explicitly disabled (`["<C-Space>"] = false`) and rebound to `<S-Space>`.
2. **Preventing duplicate Ansible diagnostics:** `ansiblels` runs `ansible-lint` (which wraps `yamllint`). In `lua/plugins/coding.lua`, `["yaml.ansible"] = {}` **must remain an explicit empty table**. Deleting the key causes `nvim-lint` to split `yaml.ansible` on `.` and fall back to `yaml = { "yamllint" }`, producing duplicate warnings.
3. **`ansible-vim` lazy-loading:** `pearofducks/ansible-vim` must load on `event = { "BufReadPre", "BufNewFile" }`, not `ft`. Otherwise `yaml.ansible` filetype detection does not run before buffer load and `ansiblels` will not attach.
4. **`taplo` LSP binary:** Package-manager builds of `taplo` (PyPI/RPM) often omit Cargo's `lsp` feature flag and exit with `the LSP is not part of this build`. `scripts/install_deps.py` installs the LSP-enabled binary to `~/.local/bin/taplo`. Verify with `taplo lsp --help`.
5. **`shfmt` packaging:** Installed via `uv tool install shfmt-py` because Fedora dropped the native `shfmt` RPM after Fedora 41.
6. **RPM `.spec` syntax:** `tree-sitter-manager.nvim` does not include an `rpm`/`rpmspec` parser. Do not add `"rpm"` to `ensure_installed`; Neovim's built-in `spec.vim` handles `.spec` highlighting.
7. **`snacks.nvim` healthcheck noise:** Only `snacks.lazygit` is enabled. Warnings/errors in `:checkhealth snacks` for `image`, `notifier`, `picker`, `explorer`, etc. are expected and safe to ignore.
8. **Inspecting LSP clients in Neovim 0.12:** `:LspInfo` was removed in `nvim-lspconfig`. Use `:checkhealth vim.lsp` or run:
```vim
:lua print(vim.inspect(vim.tbl_map(function(c) return c.name end, vim.lsp.get_clients({ bufnr = 0 }))))

```
9. **Legacy Vim config archive:** Dropped options and keymaps from the original `.vimrc` are preserved as commented-out blocks at the bottom of `lua/config/options.lua` and `lua/config/keymaps.lua`.
10. **Private overrides:** Add `pcall(require, "config.local")` to `init.lua` and store private YAML schema mappings or work-specific paths in `lua/config/local.lua` (gitignored).
