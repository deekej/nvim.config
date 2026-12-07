-- Neovim 0.12 native LSP configuration
vim.diagnostic.config({
  virtual_text = { prefix = "●" },
  severity_sort = true,
  float = { border = "rounded" },
})

-- Merge blink.cmp capabilities into all LSPs
local capabilities = require("blink.cmp").get_lsp_capabilities()
vim.lsp.config("*", { capabilities = capabilities })

-- YAML LSP + SchemaStore + custom Konflux/Red Hat schema hooks
vim.lsp.config("yamlls", {
  settings = {
    yaml = {
      schemaStore = { enable = false, url = "" },
      schemas = vim.tbl_extend("force", require("schemastore").yaml.schemas(), {
        -- Add local or raw GitHub Konflux CRD JSON schemas here:
        -- ["file:///path/to/releaseplanadmission-schema.json"] = "**/releaseplanadmission*.yaml",
      }),
      validate = true,
      completion = true,
      hover = true,
    },
  },
})

-- JSON LSP + SchemaStore
vim.lsp.config("jsonls", {
  settings = {
    json = {
      schemas = require("schemastore").json.schemas(),
      validate = { enable = true },
    },
  },
})

-- Enable language servers (installed via RPM / uv / user-local npm)
vim.lsp.enable({
  "ruff",
  "basedpyright",
  "bashls",
  "ansiblels",
  "yamlls",
  "jsonls",
  "taplo",
  "clangd",
})

-- Buffer-local LSP keymaps
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("UserLspConfig", { clear = true }),
  callback = function(ev)
    local bmap = function(mode, lhs, rhs, desc)
      vim.keymap.set(mode, lhs, rhs, { buffer = ev.buf, silent = true, desc = desc })
    end
    bmap("n", "gd", vim.lsp.buf.definition, "LSP: Go to definition")
    bmap("n", "gD", vim.lsp.buf.declaration, "LSP: Go to declaration")
    bmap("n", "gr", vim.lsp.buf.references, "LSP: References")
    bmap("n", "gi", vim.lsp.buf.implementation, "LSP: Implementation")
    bmap("n", "K", vim.lsp.buf.hover, "LSP: Hover docs")
    bmap("n", "<Leader>rn", vim.lsp.buf.rename, "LSP: Rename symbol")
    bmap({ "n", "v" }, "<Leader>ca", vim.lsp.buf.code_action, "LSP: Code action")
    bmap("n", "<Leader>d", vim.diagnostic.open_float, "Diagnostics: Line float")
    bmap("n", "[d", function() vim.diagnostic.jump({ count = -1, float = true }) end, "Prev diagnostic")
    bmap("n", "]d", function() vim.diagnostic.jump({ count = 1, float = true }) end, "Next diagnostic")
  end,
})
