vim.pack.add {
  'https://github.com/nvim-treesitter/nvim-treesitter-context',
}

require('treesitter-context').setup {
  enable = true,
  max_lines = 5,
  min_window_height = 10,
  line_numbers = true,
  multiline_threshold = 20,
  trim_scope = 'outer',
  mode = 'cursor',
  separator = nil,
  zindex = 20,
  on_attach = nil,
}
local ts = vim.treesitter

local function goto_scope_start()
  local node = ts.get_node()

  while node do
    local type = node:type()

    if type == 'function_declaration'
        or type == 'function_definition'
        or type == 'method_definition'
        or type == 'class_declaration'
        or type == 'class_definition' then
      vim.api.nvim_win_set_cursor(0, { node:start() + 1, 0 })
      return
    end

    node = node:parent()
  end
end

vim.keymap.set('n', '<leader>bs', goto_scope_start, {
  desc = 'Go to current block start',
})
