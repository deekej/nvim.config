local augroup = vim.api.nvim_create_augroup
local autocmd = vim.api.nvim_create_autocmd

-- Clear search highlight on startup
autocmd("VimEnter", {
  group = augroup("ClearSearchOnStart", { clear = true }),
  callback = function() vim.fn.setreg("/", "") end,
})

-- Restore last cursor position
autocmd("BufReadPost", {
  group = augroup("RestoreCursor", { clear = true }),
  callback = function()
    local mark = vim.api.nvim_buf_get_mark(0, '"')
    local lcount = vim.api.nvim_buf_line_count(0)
    if mark[1] > 1 and mark[1] <= lcount then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

-- High-contrast Insert mode cursor color across light and dark themes
autocmd("ColorScheme", {
  group = augroup("CustomCursorColors", { clear = true }),
  callback = function()
    local bg = vim.o.background == "light" and "#c84053" or "#ffa066"
    vim.api.nvim_set_hl(0, "iCursor", { fg = "#ffffff", bg = bg })
  end,
})

-- Start in Insert mode for git commit messages
autocmd("FileType", {
  group = augroup("GitCommitInsert", { clear = true }),
  pattern = "gitcommit",
  callback = function()
    vim.cmd("normal! gg")
    vim.cmd("startinsert!")
  end,
})

-- Filetype-specific rules ported from vimrc
local ft_group = augroup("CustomFiletypes", { clear = true })

autocmd("FileType", {
  group = ft_group,
  pattern = "make",
  callback = function()
    vim.opt_local.spell = false
    vim.opt_local.expandtab = false
  end,
})

autocmd("FileType", {
  group = ft_group,
  pattern = "c",
  callback = function()
    vim.opt_local.spell = true
    vim.opt_local.textwidth = 80
  end,
})

autocmd("FileType", {
  group = ft_group,
  pattern = { "cpp", "php", "tex" },
  callback = function()
    vim.opt_local.spell = true
    vim.opt_local.textwidth = 120
  end,
})

autocmd("FileType", {
  group = ft_group,
  pattern = { "sh", "bash" },
  callback = function() vim.opt_local.spell = true end,
})

autocmd("FileType", {
  group = ft_group,
  pattern = "python",
  callback = function()
    vim.opt_local.spell = true
    vim.opt_local.textwidth = 79
    vim.opt_local.colorcolumn = "73,80"
  end,
})

autocmd("FileType", {
  group = ft_group,
  pattern = "spec",
  callback = function()
    vim.opt_local.spell = false
    vim.opt_local.textwidth = 120
  end,
})

autocmd("FileType", {
  group = ft_group,
  pattern = { "yaml", "yaml.ansible" },
  callback = function()
    for _, key in ipairs({ "0#", "o", "O", "-", "<:>", "*<Return>" }) do
      vim.opt_local.indentkeys:remove(key)
    end
  end,
})

-- Sensitive files: block swap, backup, undo, shada, and clipboard leaks
local sensitive_group = augroup("SensitiveFiles", { clear = true })

local function lock_down_buffer()
  vim.opt_local.spell = false
  vim.opt_local.swapfile = false
  vim.opt_local.backup = false
  vim.opt_local.writebackup = false
  vim.opt_local.undofile = false
  -- Global options: prevent writing yanks/registers to shada or system clipboard
  vim.opt.shada = ""
  vim.opt.clipboard = ""
end

autocmd({ "BufReadPre", "BufNewFile" }, {
  group = sensitive_group,
  pattern = {
    "/dev/shm/*",                 -- pass edit
    "/run/user/*",                -- tmpfs runtime files (includes $XDG_RUNTIME_DIR/containers/auth.json)
    "/tmp/pass.*",                -- pass fallback
    "*/.gnupg/*",                 -- GPG keychain
    "*/.password-store/*",        -- Pass CLI storage
    "*/.ssh/*",                   -- Whole SSH folder
    "*/containers/*auth*.json",   -- Podman / Buildah / Skopeo registry auth
    "*/.docker/*config*.json",    -- Docker / legacy registry auth
    "*pull-secret*",              -- Red Hat / Quay / OCP pull secrets
    "*/.kube/config",             -- OpenShift / K8s OAuth tokens
    "*.kubeconfig",
    "*oauth*",                    -- OAuth token/credential files
    "*.token",
    "*_token",
    "*_token.*",
    "*bitwarden*",
    "*vault*",
    "*secret*",
    "*.env",
    "*.env.*",
    "*.pem",
    "*.key",
  },
  callback = lock_down_buffer,
})

autocmd("FileType", {
  group = sensitive_group,
  pattern = "ansible.vault",
  callback = lock_down_buffer,
})
