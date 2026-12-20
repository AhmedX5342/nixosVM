vim.pack.add {
  { src = 'https://github.com/akinsho/bufferline.nvim' },
  { src = 'https://github.com/nvim-tree/nvim-web-devicons' },
}
require('bufferline').setup {
  options = {
    mode = "buffers",

    diagnostics = "nvim_lsp",

    always_show_bufferline = true,

    show_buffer_close_icons = true,
    show_close_icon = false,

    separator_style = "thin",

    offsets = {
      {
        filetype = "neo-tree",
        text = "File Explorer",
        highlight = "Directory",
        separator = true,
      },
    },

    diagnostics_indicator = function(count, level)
      local icon = level:match("error") and " "
        or level:match("warning") and " "
        or " "

      return icon .. count
    end,

    modified_icon = "●",

    close_icon = "󰅖",

    left_trunc_marker = "",
    right_trunc_marker = "",

    color_icons = true,

    hover = {
      enabled = true,
      delay = 200,
      reveal = { "close" },
    },
  },
}

-- Buffer navigation
vim.keymap.set("n", "<Tab>", "<cmd>BufferLineCycleNext<CR>", {
  desc = "Next buffer",
})

vim.keymap.set("n", "<S-Tab>", "<cmd>BufferLineCyclePrev<CR>", {
  desc = "Previous buffer",
})

-- VS Code style Ctrl+Tab
vim.keymap.set("n", "<C-Tab>", "<cmd>BufferLineCycleNext<CR>", {
  desc = "Next buffer",
})

vim.keymap.set("n", "<C-S-Tab>", "<cmd>BufferLineCyclePrev<CR>", {
  desc = "Previous buffer",
})

-- Close current buffer
vim.keymap.set("n", "<leader>x", "<cmd>bdelete<CR>", {
  desc = "Close buffer",
})

-- Move buffers left/right
vim.keymap.set("n", "<leader><", "<cmd>BufferLineMovePrev<CR>", {
  desc = "Move buffer left",
})

vim.keymap.set("n", "<leader>>", "<cmd>BufferLineMoveNext<CR>", {
  desc = "Move buffer right",
})


vim.api.nvim_set_hl(0, "BufferLineFill", {
  bg = "NONE",
})

vim.api.nvim_set_hl(0, "BufferLineBackground", {
  bg = "NONE",
})

vim.api.nvim_set_hl(0, "BufferLineBufferSelected", {
  bg = "NONE",
  bold = true,
})

vim.api.nvim_set_hl(0, "BufferLineTabSelected", {
  bg = "NONE",
  bold = true,
})

vim.api.nvim_set_hl(0, "BufferLineSeparator", {
  bg = "NONE",
})

vim.api.nvim_set_hl(0, "BufferLineSeparatorSelected", {
  bg = "NONE",
})

vim.api.nvim_set_hl(0, "BufferLineModified", {
  fg = "#e0af68",
  bg = "NONE",
})

vim.api.nvim_set_hl(0, "BufferLineModifiedSelected", {
  fg = "#9ece6a",
  bg = "NONE",
})
