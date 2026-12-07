return {
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      current_line_blame = false, -- Manual toggle via <Leader>gb
      on_attach = function(bufnr)
        local gs = require("gitsigns")
        local bmap = function(mode, l, r, desc)
          vim.keymap.set(mode, l, r, { buffer = bufnr, silent = true, desc = desc })
        end
        bmap("n", "]c", function()
          if vim.wo.diff then vim.cmd.normal({ "]c", bang = true }) else gs.nav_hunk("next") end
        end, "Next git hunk")
        bmap("n", "[c", function()
          if vim.wo.diff then vim.cmd.normal({ "[c", bang = true }) else gs.nav_hunk("prev") end
        end, "Prev git hunk")
        bmap("n", "<Leader>gb", gs.toggle_current_line_blame, "Git: Toggle line blame")
        bmap("n", "<Leader>gp", gs.preview_hunk, "Git: Preview hunk")
        bmap("n", "<Leader>gs", gs.stage_hunk, "Git: Stage hunk")
        bmap("n", "<Leader>gr", gs.reset_hunk, "Git: Reset hunk")
        bmap("n", "<Leader>gd", gs.diffthis, "Git: Diff this")
      end,
    },
  },
}
