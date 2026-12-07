return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = { "nvim-lua/plenary.nvim", "MunifTanjim/nui.nvim", "nvim-mini/mini.icons" },
    keys = {
      { "<C-n>", "<cmd>Neotree toggle reveal_force_cwd<cr>", desc = "Toggle Neo-tree" },
    },
    opts = {
      close_if_last_window = true,
      window = {
        width = 40,
        mappings = {
          ["gx"] = function(state)
            local node = state.tree:get_node()
            local path = node and (node.path or node:get_id())
            if path then
              vim.ui.open(path)
            end
          end,
        },
      },
      filesystem = {
        filtered_items = { visible = true, hide_dotfiles = false, hide_gitignored = false },
        follow_current_file = { enabled = true },
        use_libuv_file_watcher = true,
      },
    },
  },
  {
    "DrKJeff16/project.nvim",
    event = "VeryLazy",
    opts = {
      use_git = true,
      patterns = { ".git", "pyproject.toml", "Makefile", "ansible.cfg" },
      fzf_lua = { enabled = true },
    },
    keys = {
      { "<Leader>fp", "<cmd>Project fzf-lua<cr>", desc = "Projects (fzf-lua)" },
    },
  },
  {
    "ibhagwan/fzf-lua",
    dependencies = { "nvim-mini/mini.icons" },
    opts = { "default-title" },
    keys = {
      { "<F3>", "<cmd>FzfLua files<cr>", desc = "Find files (CtrlP replacement)" },
      { "<Leader>ff", "<cmd>FzfLua files<cr>", desc = "Find files" },
      { "<Leader>fg", "<cmd>FzfLua live_grep<cr>", desc = "Live grep" },
      { "<Leader>fb", "<cmd>FzfLua buffers<cr>", desc = "Find buffers" },
      { "<Leader>fr", "<cmd>FzfLua oldfiles<cr>", desc = "Recent files" },
      { "<Leader>fs", "<cmd>FzfLua lsp_document_symbols<cr>", desc = "Document symbols" },
      { "<Leader>fw", "<cmd>FzfLua grep_cword<cr>", desc = "Grep word under cursor" },
    },
  },
  {
    "MagicDuck/grug-far.nvim",
    cmd = "GrugFar",
    opts = {},
    keys = {
      { "<Leader>sr", "<cmd>GrugFar<cr>", desc = "Search and replace (grug-far)" },
      {
        "<Leader>sw",
        function() require("grug-far").open({ prefills = { search = vim.fn.expand("<cword>") } }) end,
        desc = "Search/replace word under cursor",
      },
    },
  },
  {
    "nvim-mini/mini.align",
    keys = {
      { "ga", mode = { "n", "x" }, desc = "Align" },
      { "gA", mode = { "n", "x" }, desc = "Align with preview" },
    },
    opts = {},
  },
  {
    "nvim-mini/mini.pairs",
    event = "InsertEnter",
    opts = {},
  },
}
