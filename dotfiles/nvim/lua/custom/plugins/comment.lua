vim.pack.add {
  { src = 'https://github.com/numToStr/Comment.nvim' },
  { src = 'https://github.com/JoosepAlviste/nvim-ts-context-commentstring' },
}
require('ts_context_commentstring').setup {
  enable_autocmd = false,
}

require('Comment').setup {
  pre_hook = require('ts_context_commentstring.integrations.comment_nvim').create_pre_hook(),
  padding = true,
  sticky = true,

  toggler = {
    line = 'gcc',
    block = 'gbc',
  },

  opleader = {
    line = 'gc',
    block = 'gb',
  },

  extra = {
    above = 'gcO',
    below = 'gco',
    eol = 'gcA',
  },
}
