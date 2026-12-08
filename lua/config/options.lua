local opt = vim.opt

-- Appearance & Encoding
opt.termguicolors = true
opt.background = "light"
opt.title = true
opt.encoding = "utf-8"
opt.fileencoding = "utf-8"
opt.fileencodings = { "utf-8", "iso-8859-2", "cp1250" }
opt.list = true
opt.listchars = { tab = "» ", trail = "·", nbsp = "␣", precedes = "<", extends = ">" }
opt.colorcolumn = "81,121,161"
opt.cursorline = true
opt.number = true
opt.signcolumn = "yes"

-- Cursor shape and mode-specific highlight groups (triggers OSC 12 in Ghostty)
opt.guicursor = "n-v-c-sm:block-Cursor,i-ci-ve:ver25-iCursor,r-cr-o:hor20-Cursor"

-- Spelling
opt.spelllang = "en"
opt.spell = false

-- Backups, Swap & Undo (RAM-backed via systemd tmpfs, wiped on reboot)
local runtime = (vim.env.XDG_RUNTIME_DIR or ("/run/user/" .. vim.fn.system("id -u"):gsub("%s+", ""))) .. "/nvim"
for _, dir in ipairs({ "swap", "backup", "undo" }) do
  vim.fn.mkdir(runtime .. "/" .. dir, "p", tonumber("0700", 8))
end

opt.backup = true
opt.directory = runtime .. "/swap//"
opt.backupdir = runtime .. "/backup//"
opt.undodir = runtime .. "/undo//"
opt.undofile = true
opt.history = 128

-- Mouse & Clipboard
opt.mouse = "a"
opt.mousemodel = "popup"
opt.clipboard = "unnamed" -- Toggle to unnamedplus with <F9>
opt.hidden = true

-- Search
opt.hlsearch = true
opt.incsearch = true
opt.ignorecase = true
opt.smartcase = true
opt.wrapscan = true

-- Indentation & Tabs
opt.backspace = { "indent", "eol", "start" }
opt.smarttab = true
opt.expandtab = true
opt.tabstop = 2
opt.shiftwidth = 2
opt.softtabstop = 2
opt.autoindent = true
opt.shiftround = true
opt.joinspaces = false
opt.cinkeys:remove("0#")
opt.indentkeys:remove("0#")

-- Wrapping & Scrolling
opt.wrap = false
opt.linebreak = true
opt.showbreak = "↳ "
opt.scrolloff = 2
opt.sidescroll = 0
opt.sidescrolloff = 2

-- Statusline & Tabline
opt.laststatus = 3
opt.showmode = false -- Shown by lualine
opt.showcmd = true
opt.report = 3
opt.showtabline = 2

-- Folding
opt.foldmethod = "indent"
opt.foldlevelstart = 0
opt.foldnestmax = 1
opt.foldenable = false

-- Diff
opt.diffopt:append({
  "internal", "vertical", "filler", "context:10",
  "iwhite", "iwhiteeol", "algorithm:patience", "indent-heuristic",
})

-- Syntax perf
opt.synmaxcol = 512

-- Neovide GUI font and rendering settings (ignored by terminal Neovim)
if vim.g.neovide then
  -- Font family, point size, hinting, and edging (comma-separated fallbacks supported)
  vim.o.guifont = "SauceCodePro Nerd Font:h14:#h-slight:#e-subpixelantialias"

  -- Extra vertical spacing between lines (in pixels)
  vim.opt.linespace = 0

  -- Runtime zoom multiplier and text weight/contrast tuning
  vim.g.neovide_scale_factor = 1.0
  vim.g.neovide_text_gamma = 0.0
  vim.g.neovide_text_contrast = 0.5

  -- Snappier cursor animations
  vim.g.neovide_cursor_animation_length = 0.03
  vim.g.neovide_cursor_trail_length = 0.06
end

-- =============================================================================
-- Disabled (migrated from legacy vimrc for future reference)
-- =============================================================================
-- opt.autochdir = true                -- Conflicts with project.nvim
-- opt.cindent = true                  -- Conflicts with Python/YAML/Tree-sitter indent
-- opt.lazyredraw = true               -- Causes floating window UI glitches in Neovim
-- opt.shellcmdflag = "-ic"            -- Slows plugins by loading oh-my-zsh/p10k on shell calls
-- opt.tags = ".ctags;"                -- Dropped gtags/ctags for now
-- opt.autowrite = true
-- opt.showmatch = true
-- opt.matchtime = 2
