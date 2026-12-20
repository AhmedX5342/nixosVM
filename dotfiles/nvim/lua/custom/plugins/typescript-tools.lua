vim.pack.add({
  {
    src = "https://github.com/pmizio/typescript-tools.nvim",
  },
  {
    src = "https://github.com/nvim-lua/plenary.nvim",
  },
})

require("typescript-tools").setup({
  settings = {
    separate_diagnostic_server = true,
    publish_diagnostic_on = "insert_leave",
    complete_function_calls = true,
    expose_as_code_action = "all",

    tsserver_max_memory = "auto",

    tsserver_file_preferences = {
      includeCompletionsForModuleExports = true,
      includeInlayParameterNameHints = "all",
      includeInlayFunctionParameterTypeHints = true,
      includeInlayVariableTypeHints = true,
      quotePreference = "auto",
    },

    jsx_close_tag = {
      enable = true,
      filetypes = {
        "javascriptreact",
        "typescriptreact",
      },
    },
  },
})

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(event)
    local opts = { buffer = event.buf, silent = true }

    vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
    vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)
    vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
    vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts)
    vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
  end,
})
