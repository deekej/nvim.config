# AGENTS.md — Neovim Configuration Maintenance Instructions

This repository contains the user's Neovim 0.12+ configuration (`~/.config/nvim`), tracked publicly on GitHub.

## Core Priorities (Strict Order)

1. **Security:** Never weaken `SensitiveFiles` protections in `lua/config/autocmds.lua` or move `swap`/`backup`/`undo` out of `$XDG_RUNTIME_DIR/nvim`. Never commit secrets, PII, employer-specific names, internal URLs, or private schema paths to tracked files; place machine- or work-specific overrides in gitignored `lua/config/local.lua`.
2. **Stability:** Prefer mature, well-maintained plugins over bleeding-edge or single-maintainer experiments. Keep `lazy-lock.json` updated and committed when changing plugins. Avoid breaking existing keymaps without explicit approval.
3. **Speed:** Preserve lazy loading (`ft`, `cmd`, `keys`, `event`), disable unused modules in multi-purpose plugins (such as `snacks.nvim`), and avoid slow startup hooks or shell-heavy autocmds.

## Hard Constraints

- **No AI plugins** unless the user explicitly asks to add one.
- **No Mason (`mason.nvim`)** and no duplicated toolchains. Prefer installing external binaries in this order: Fedora RPM (`dnf`) -> `uv tool` -> `pnpm` (only when Node.js is required upstream). Keep `scripts/install_deps.py` in sync whenever adding or removing external tools.
- **Manual-only workflows:**
  - `blink.cmp`: keep `completion.menu.auto_show = false` (manual trigger via `<S-Space>`, never `<C-Space>`).
  - `conform.nvim`: keep `format_on_save = false` (manual trigger via `<Leader>cf`).
  - `gitsigns.nvim`: keep `current_line_blame = false` (manual toggle via `<Leader>gb`).
- **Leader key:** `<Leader>` is `<C-Space>` via `vim.keycode("<C-Space>")` set at the top of `init.lua`. Never bind `<C-Space>` to a plugin action.
- **Terminal compatibility:** Primary terminal is Ghostty on Linux. Never bind `<C-S-W>` in Neovim (conflicts with Ghostty tab close).
- **Do not re-introduce legacy Vim options:** `autochdir` (conflicts with `project.nvim`), `cindent` (conflicts with Tree-sitter/Python/YAML), `lazyredraw` (floating UI glitches), `shellcmdflag=-ic` (loads interactive ZSH on every subprocess).
- **Retiring settings/keymaps:** Move disabled items to the commented-out `Disabled` section at the bottom of `lua/config/options.lua` or `lua/config/keymaps.lua` instead of deleting them outright.

## Architecture & Known Caveats

- **Neovim 0.12 Native LSP:** Configure servers in `lua/config/lsp.lua` using `vim.lsp.config()` and `vim.lsp.enable()`. Do not use deprecated `require("lspconfig").<server>.setup()`.
- **`nvim-lint` + `ansiblels`:** Keep `["yaml.ansible"] = {}` in `lua/plugins/coding.lua` so `nvim-lint` does not fall back to `yaml` and duplicate `ansiblels` diagnostics.
- **`ansible-vim`:** Must load on `event = { "BufReadPre", "BufNewFile" }` so `yaml.ansible` detection runs before LSP attachment.
- **`snacks.nvim`:** Enabled solely for `snacks.lazygit`. Keep overlapping modules (`explorer`, `picker`, `dashboard`, `notifier`, `indent`, `statuscolumn`, `words`) disabled.
- **`tree-sitter-manager.nvim`:** Do not add `"rpm"` to `ensure_installed` (not in its registry; Neovim's built-in `spec.vim` is used).
- **`taplo`:** Requires an LSP-enabled build (`taplo lsp --help` must succeed).
- **`lazy.nvim`:** Keep `rocks = { enabled = false }`.

## Required Checklist After Any Change

1. Verify syntax and startup with `nvim --headless "+qa"` and check `:checkhealth` for regressions.
2. Update `scripts/install_deps.py` if any external binary was added or removed.
3. Update `SHORTCUTS.md` if any keymaps were added, changed, or removed.
4. Update `README.md` and `ARCHITECTURE.md` if plugins, file structure, or caveats changed.
5. Audit `git diff` to verify zero PII or private details are staged before committing.
