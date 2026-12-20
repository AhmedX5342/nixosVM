vim.pack.add {
  {
    src = 'https://github.com/kevinhwang91/nvim-ufo',
  },
  {
    src = 'https://github.com/kevinhwang91/promise-async',
  },
}

-- Better fold icons
vim.o.fillchars = 'eob: ,fold: ,foldopen:,foldclose:,foldsep: '

vim.o.foldcolumn = '1'
vim.o.foldlevel = 99
vim.o.foldlevelstart = 99
vim.o.foldenable = true

local function fold_handler(virtText, lnum, endLnum, width, truncate)
  local newVirtText = {}
  local suffix = ('   %d '):format(endLnum - lnum)
  local suffixWidth = vim.fn.strdisplaywidth(suffix)
  local targetWidth = width - suffixWidth
  local currentWidth = 0

  for _, chunk in ipairs(virtText) do
    local text = chunk[1]
    local chunkWidth = vim.fn.strdisplaywidth(text)

    if currentWidth + chunkWidth < targetWidth then
      table.insert(newVirtText, chunk)
    else
      text = truncate(text, targetWidth - currentWidth)
      table.insert(newVirtText, { text, chunk[2] })

      local textWidth = vim.fn.strdisplaywidth(text)
      if currentWidth + textWidth < targetWidth then suffix = suffix .. (' '):rep(targetWidth - currentWidth - textWidth) end
      break
    end

    currentWidth = currentWidth + chunkWidth
  end

  table.insert(newVirtText, { suffix, 'MoreMsg' })
  return newVirtText
end

require('ufo').setup {
  provider_selector = function(_, filetype, _)
    if filetype == 'git' then return '' end

    return { 'lsp', 'indent' }
  end,

  fold_virt_text_handler = fold_handler,

  preview = {
    win_config = {
      border = 'rounded',
      winblend = 0,
    },
    mappings = {
      scrollU = '<C-u>',
      scrollD = '<C-d>',
    },
  },
}

-- Keymaps
local ufo = require 'ufo'

vim.keymap.set('n', 'zR', ufo.openAllFolds, { desc = 'Open all folds' })
vim.keymap.set('n', 'zM', ufo.closeAllFolds, { desc = 'Close all folds' })
vim.keymap.set('n', 'zr', ufo.openFoldsExceptKinds, { desc = 'Open folds' })
vim.keymap.set('n', 'zm', ufo.closeFoldsWith, { desc = 'Close folds' })

-- VS Code style: peek folded code
vim.keymap.set('n', 'K', function()
  local winid = ufo.peekFoldedLinesUnderCursor()
  if not winid then vim.lsp.buf.hover() end
end, { desc = 'Peek fold / Hover' })
