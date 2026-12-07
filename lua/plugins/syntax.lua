return {
  {
    "romus204/tree-sitter-manager.nvim",
    lazy = false,
    config = function()
      require("tree-sitter-manager").setup({
        ensure_installed = {
          "asm", "bash", "c", "cpp", "csv", "dockerfile", "gitcommit",
          "http", "json", "latex", "lua", "make", "markdown",
          "markdown_inline", "python", "toml", "vim", "vimdoc", "yaml",
        },
        highlight = true,
      })
    end,
  },
  {
    "pearofducks/ansible-vim",
    event = { "BufReadPre", "BufNewFile" },
    init = function()
      vim.g.ansible_unindent_after_newline = 1
      vim.g.ansible_extra_keywords_highlight = 1
    end,
  },
  {
    "eyebrowkang/ansible-vault.nvim",
    cmd = { "AnsibleVaultEncrypt", "AnsibleVaultDecrypt" },
    opts = {},
    keys = {
      { "<Leader>ve", "<cmd>AnsibleVaultEncrypt<cr>", desc = "Ansible Vault: Encrypt" },
      { "<Leader>vd", "<cmd>AnsibleVaultDecrypt<cr>", desc = "Ansible Vault: Decrypt" },
    },
  },
  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = { "markdown" },
    dependencies = { "nvim-mini/mini.icons" },
    opts = { enabled = true },
    keys = {
      { "<Leader>um", "<cmd>RenderMarkdown toggle<cr>", desc = "Toggle Markdown rendering" },
    },
  },
  {
    "hat0uma/csvview.nvim",
    ft = { "csv", "tsv" },
    cmd = { "CsvViewEnable", "CsvViewDisable", "CsvViewToggle" },
    opts = {
      view = { display_mode = "border" },
    },
    config = function(_, opts)
      require("csvview").setup(opts)
      vim.api.nvim_create_autocmd("FileType", {
        pattern = { "csv", "tsv" },
        callback = function(ev) require("csvview").enable(ev.buf) end,
      })
    end,
    keys = {
      { "<Leader>uc", "<cmd>CsvViewToggle<cr>", desc = "Toggle CSV view" },
    },
  },
  {
    "mistweaverco/kulala.nvim",
    ft = { "http", "rest" },
    opts = { global_keymaps = false },
    keys = {
      { "<Leader>Rs", function() require("kulala").run() end, desc = "Kulala: Send request" },
      { "<Leader>Ra", function() require("kulala").run_all() end, desc = "Kulala: Send all requests" },
      { "<Leader>Rb", function() require("kulala").scratchpad() end, desc = "Kulala: Open scratchpad" },
    },
  },
}
