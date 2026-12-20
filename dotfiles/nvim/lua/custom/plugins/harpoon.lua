vim.pack.add {
  {
    src = 'https://github.com/ThePrimeagen/harpoon',
  },
  { src = 'https://github.com/nvim-lua/plenary.nvim' },
}
require('harpoon').setup {
  global_settings = {
    save_on_toggle = false,
    save_on_change = true,
    enter_on_sendcmd = false,
    tmux_autoclose_windows = false,
    excluded_filetypes = { 'harpoon' },
    mark_branch = false,
    tabline = false,
  },

  menu = {
    width = vim.api.nvim_win_get_width(0) - 4,
  },
}

local mark = require 'harpoon.mark'
local ui = require 'harpoon.ui'

vim.keymap.set('n', '<leader>a', function() mark.add_file() end, { desc = 'Harpoon add file' })

vim.keymap.set('n', '<leader>A', function() ui.toggle_quick_menu() end, { desc = 'Harpoon menu' })

vim.keymap.set('n', '<leader>1', function() ui.nav_file(1) end)
vim.keymap.set('n', '<leader>2', function() ui.nav_file(2) end)
vim.keymap.set('n', '<leader>3', function() ui.nav_file(3) end)
vim.keymap.set('n', '<leader>4', function() ui.nav_file(4) end)
vim.keymap.set('n', '<leader>5', function() ui.nav_file(5) end)
vim.keymap.set('n', '<leader>6', function() ui.nav_file(6) end)
vim.keymap.set('n', '<leader>7', function() ui.nav_file(7) end)
vim.keymap.set('n', '<leader>8', function() ui.nav_file(8) end)
vim.keymap.set('n', '<leader>9', function() ui.nav_file(9) end)
vim.keymap.set('n', '<leader>0', function() ui.nav_file(10) end)



