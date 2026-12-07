return {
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
}
