local map = vim.keymap.set
local silent = { silent = true }

-- Command-line typo abbreviations
local abbrevs = {
  W = "w", ["W!"] = "w!", Q = "q", ["Q!"] = "q!",
  Qa = "qa", Wq = "wq", Wqa = "wqa", mkae = "make", maek = "make",
}
for k, v in pairs(abbrevs) do
  vim.cmd(("cnoreabbrev %s %s"):format(k, v))
end

-- Search & Editing
map({ "n", "v" }, "<Esc><Esc>", "<Esc>:nohlsearch<CR>", { silent = true, desc = "Clear search highlight" })
map("i", "<S-Tab>", "<C-v><Tab>", { desc = "Insert literal TAB" })
map("i", "<S-Del>", "<Del>", { desc = "Fix Shift+Del" })
map({ "n", "i" }, "<C-BS>", "<Del>", { silent = true, desc = "Ctrl+Backspace as Delete" })
map("n", "<C-S-BS>", "v^<Right>d", { silent = true, desc = "Hungry delete whitespace" })
map("i", "<C-S-BS>", "<Esc>v^<Right>c", { silent = true, desc = "Hungry delete whitespace" })
map("n", "<C-Del>", [[:%s/\s\+$//e<CR>]], { silent = true, desc = "Strip trailing whitespace" })
map("i", "<C-Del>", [[<Esc>:%s/\s\+$//e<CR>a]], { silent = true, desc = "Strip trailing whitespace" })
map("n", "gf", "<C-w>gf", { desc = "Open file under cursor in new tab" })

-- Half-page scroll with Shift+Up/Down
map({ "n", "v" }, "<S-Up>", "<C-u>", { desc = "Scroll up half-page" })
map("i", "<S-Up>", "<Esc><C-u>a", { desc = "Scroll up half-page" })
map({ "n", "v" }, "<S-Down>", "<C-d>", { desc = "Scroll down half-page" })
map("i", "<S-Down>", "<Esc><C-d>a", { desc = "Scroll down half-page" })

-- Registers & Syntax inspect
map({ "n", "i" }, "<F12>", "<Esc>:registers<CR>", { silent = true, desc = "Show registers" })
map("n", "<C-Home>", vim.show_pos, { desc = "Inspect highlight/Treesitter group under cursor" })

-- Dynamic Tab Widths (Ctrl+F1/F2/F3)
for idx, width in ipairs({ 2, 4, 8 }) do
  local key = ("<C-F%d>"):format(idx)
  local set_w = function()
    vim.opt_local.tabstop = width
    vim.opt_local.softtabstop = width
    vim.opt_local.shiftwidth = width
    vim.notify("Tab width: " .. width)
  end
  map({ "n", "i" }, key, set_w, { silent = true, desc = "Set tab width to " .. width })
end

-- Colorscheme Switching (F5-F8 mapped to Kanagawa variants)
map({ "n", "i" }, "<F5>", function()
  if vim.o.background == "light" then
    vim.o.background = "dark"
    vim.cmd.colorscheme("kanagawa-wave")
  else
    vim.o.background = "light"
    vim.cmd.colorscheme("kanagawa-lotus")
  end
end, { silent = true, desc = "Toggle Light/Dark (Kanagawa Lotus/Wave)" })

map({ "n", "i" }, "<F6>", function()
  vim.o.background = "light"
  vim.cmd.colorscheme("kanagawa-lotus")
end, { silent = true, desc = "Kanagawa Lotus (Light)" })

map({ "n", "i" }, "<F7>", function()
  vim.o.background = "dark"
  vim.cmd.colorscheme("kanagawa-wave")
end, { silent = true, desc = "Kanagawa Wave (Dark)" })

map({ "n", "i" }, "<F8>", function()
  vim.o.background = "dark"
  vim.cmd.colorscheme("kanagawa-dragon")
end, { silent = true, desc = "Kanagawa Dragon (High-Contrast Dark)" })

-- Window Splits & Navigation (Terminator style)
map("n", "<A-S-I>", "<C-w>v", { desc = "Split window vertically" })
map("n", "<A-S-O>", "<C-w>s", { desc = "Split window horizontally" })
map({ "n", "i" }, "<A-Left>", "<Esc><C-w>h", { silent = true, desc = "Window left" })
map({ "n", "i" }, "<A-Right>", "<Esc><C-w>l", { silent = true, desc = "Window right" })
map({ "n", "i" }, "<A-Up>", "<Esc><C-w>k", { silent = true, desc = "Window up" })
map({ "n", "i" }, "<A-Down>", "<Esc><C-w>j", { silent = true, desc = "Window down" })

-- Shell Commands (F2 / Shift+F2)
map({ "n", "i" }, "<F2>", "<Esc>:!<Space>", { desc = "Run shell command" })
map({ "n", "i" }, "<S-F2>", "<Esc>:silent !<Space>", { desc = "Run shell command silently" })

-- Tabs (F4 / Shift+F4 / Ctrl+F4, Ctrl+Shift+Arrows, F10/F11)
map({ "n", "i" }, "<F4>", "<Esc>:tabnew<CR>", { silent = true, desc = "New tab" })
map({ "n", "i" }, "<S-F4>", "<Esc>:tab drop<Space>", { desc = "Open file in tab" })
map({ "n", "i" }, "<C-F4>", "<Esc>:tabclose<CR>", { silent = true, desc = "Close tab" })
map({ "n", "i" }, "<C-S-Left>", "<Esc>:tabprevious<CR>", { silent = true, desc = "Previous tab" })
map({ "n", "i" }, "<C-S-Right>", "<Esc>:tabnext<CR>", { silent = true, desc = "Next tab" })
map({ "n", "i" }, "<C-S-Up>", "<Esc>:tabfirst<CR>", { silent = true, desc = "First tab" })
map({ "n", "i" }, "<C-S-Down>", "<Esc>:tablast<CR>", { silent = true, desc = "Last tab" })
map({ "n", "i" }, "<F10>", "<Esc>:silent! tabmove -1<CR>", { silent = true, desc = "Move tab left" })
map({ "n", "i" }, "<F11>", "<Esc>:silent! tabmove +1<CR>", { silent = true, desc = "Move tab right" })

-- Clipboard Mode Toggle (F9)
map({ "n", "i" }, "<F9>", function()
  local current = vim.opt.clipboard:get()
  if vim.tbl_contains(current, "unnamedplus") then
    vim.opt.clipboard = "unnamed"
    vim.notify("Clipboard: Vim internal (unnamed)")
  else
    vim.opt.clipboard = "unnamedplus"
    vim.notify("Clipboard: System (unnamedplus)")
  end
end, { silent = true, desc = "Toggle Vim/System clipboard" })

-- =============================================================================
-- Disabled (migrated from legacy vimrc for future reference)
-- =============================================================================
-- map({ "n", "i" }, "<C-Space>", "<Esc><Right>%%a") -- Replaced by <Leader> and mini.pairs
-- map("i", "//", "//<Space>")                       -- Interferes with URLs/paths
-- map({ "n", "i" }, "<C-S-W>", "<C-w>c")            -- Conflicts with Ghostty close tab
-- map("n", "<C-End>", ":TagbarToggle<CR><A-Left>")  -- Tagbar dropped
-- map({ "n", "v" }, "<Leader><Tab>", ":Tab /")      -- Replaced by mini.align (ga / gA)
-- Manual bracket/quote auto-closing mappings        -- Replaced by mini.pairs
