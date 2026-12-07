return {
  {
    "rebelot/kanagawa.nvim",
    priority = 1000,
    config = function()
      require("kanagawa").setup({
        compile = false,
        commentStyle = { italic = true },
        background = { dark = "wave", light = "lotus" },
      })
      vim.cmd.colorscheme("kanagawa-lotus")
    end,
  },
  {
    "nvim-mini/mini.icons",
    lazy = true,
    opts = {},
    init = function()
      package.preload["nvim-web-devicons"] = function()
        require("mini.icons").mock_nvim_web_devicons()
        return package.loaded["nvim-web-devicons"]
      end
    end,
  },
  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    opts = {
      options = {
        theme = "auto",
        globalstatus = true,
        component_separators = { left = "", right = "" },
        section_separators = { left = "", right = "" },
      },
    },
  },
  {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    opts = {
      lazygit = { enabled = true },
      image = {
        enabled = true,
        formats = { "png", "jpg", "jpeg", "gif", "bmp", "webp", "tiff", "heic", "avif" },
        doc = {
          enabled = true,
          inline = true,
          float = true,
        },
      },
      -- Disable modules covered by dedicated plugins
      explorer = { enabled = false },
      picker = { enabled = false },
      dashboard = { enabled = false },
      notifier = { enabled = false },
      indent = { enabled = false },
      statuscolumn = { enabled = false },
      words = { enabled = false },
    },
    keys = {
      { "<Leader>gg", function() Snacks.lazygit() end, desc = "Lazygit" },
      { "<Leader>gl", function() Snacks.lazygit.log_file() end, desc = "Lazygit current file log" },
    },
  },
  {
    "isak102/ghostty.nvim",
    ft = "ghostty",
    event = "BufRead */ghostty/config",
    opts = {},
  },
  {
    "0xferrous/ansi.nvim",
    cmd = { "AnsiEnable", "AnsiDisable", "AnsiToggle" },
    opts = {
      auto_enable = false,
      auto_enable_stdin = true,
      filetypes = { "log", "ansi" },
    },
    keys = {
      { "<Leader>ua", "<cmd>AnsiToggle<cr>", desc = "Toggle ANSI color rendering" },
    },
  },
}
