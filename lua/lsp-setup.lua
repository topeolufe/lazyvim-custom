-- In lua/lsp-setup.lua

-- Use an autocommand to configure LSP on buffer attachment
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("GoLspAttach", { clear = true }),
  callback = function(args)
    local bufnr = args.buf
    -- Set omnifunc for fallback completion
    vim.bo[bufnr].omnifunc = "v:lua.vim.lsp.omnifunc"

    -- Keymaps for LSP navigation (optional, but helpful)
    -- Add your desired keymaps here...
    vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = bufnr, desc = "Go to Definition" })
    vim.keymap.set("n", "td", vim.lsp.buf.type_definition, { buffer = bufnr, desc = "Go to type definition" })
    vim.keymap.set("n", "gr", vim.lsp.buf.references, { buffer = bufnr, desc = "Go to References" })
    vim.keymap.set("n", "K", vim.lsp.buf.hover, { buffer = bufnr, desc = "Hover" })
    vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, { buffer = bufnr, desc = "Rename" })
    vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { buffer = bufnr, desc = "Selects code action" })
  end,
})

-- Configure gopls
require("lspconfig").gopls.setup({
  -- Ensure gopls starts automatically for Go files
  filetypes = { "go", "gomod" },
  -- Optional settings for gopls
  settings = {
    gopls = {
      gofumpt = true, -- Use gofumpt for formatting
      -- Add other gopls settings as needed
    },
  },
})
