vim.pack.add {
  {
    src = 'https://github.com/folke/persistence.nvim',
  },
}

require('persistence').setup {
  dir = vim.fn.stdpath 'state' .. '/sessions/',

  pre_save = function()
    vim.cmd 'Neotree close'
  end,

  options = {
    'buffers',
    'curdir',
    'tabpages',
    'winsize',
    'globals',
  },

  save_empty = false,
}

vim.api.nvim_create_autocmd('VimEnter', {
  callback = function()
    local argc = vim.fn.argc()

    if argc == 0 then
      require('persistence').load()
    elseif argc == 1 and vim.fn.isdirectory(vim.fn.argv(0)) == 1 then
      require('persistence').load()
    end
  end,
})

-- Remove Neo-tree after persistence restores the session
vim.api.nvim_create_autocmd('User', {
  pattern = 'PersistenceLoadPost',
  callback = function()
    vim.cmd 'Neotree close'
  end,
})

vim.keymap.set('n', '<leader>qs', function()
  require('persistence').load()
end, { desc = 'Restore session' })

vim.keymap.set('n', '<leader>ql', function()
  require('persistence').load { last = true }
end, { desc = 'Restore last session' })

vim.keymap.set('n', '<leader>qd', function()
  require('persistence').stop()
end, { desc = 'Stop session saving' })
