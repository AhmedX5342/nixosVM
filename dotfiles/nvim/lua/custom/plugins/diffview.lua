vim.pack.add {
  { src = 'http://github.com/sindrets/diffview.nvim' },
}

require('diffview').setup()

vim.keymap.set('n', '<leader>gd', '<cmd>DiffviewOpen<CR>', {
  desc = 'Open git diff',
})

vim.keymap.set('n', '<leader>gc', '<cmd>DiffviewClose<CR>', {
  desc = 'Close git diff',
})
