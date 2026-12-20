vim.pack.add({
  {
    src = "https://github.com/nvim-lualine/lualine.nvim",
  },
  {
    src = "https://github.com/nvim-tree/nvim-web-devicons",
  },
})

require("lualine").setup({
  options = {
    theme = "auto",
    globalstatus = true,

    section_separators = "",
    component_separators = "",

    disabled_filetypes = {
      statusline = {
        "neo-tree",
        "NvimTree",
        "TelescopePrompt",
      },
    },
  },

  sections = {
    lualine_a = {
      {
        "mode",
        fmt = function(mode)
          return mode:sub(1, 1)
        end,
      },
    },

    lualine_b = {
      {
        "branch",
        icon = " ",
      },

      {
        "diff",
        symbols = {
          added = " ",
          modified = " ",
          removed = " ",
        },
      },
    },

    lualine_c = {
      {
        "filename",
        path = 1,
        file_status = true,
        symbols = {
          modified = " ●",
          readonly = "",
          unnamed = "[No Name]",
        },
      },
    },

    lualine_x = {
      {
        "diagnostics",
        symbols = {
          error = " ",
          warn = " ",
          info = " ",
          hint = "󰌵 ",
        },
      },

      {
        "searchcount",
        maxcount = 999,
        timeout = 500,
        fmt = function(str)
          if str == "" then
            return ""
          end
          return " " .. str
        end,
      },
    },

    lualine_y = {
      {
        "filetype",
        icon_only = false,
      },
    },

    lualine_z = {
      {
        "location",
      },
      {
        "progress",
      },
    },
  },

  inactive_sections = {
    lualine_a = {},
    lualine_b = {},

    lualine_c = {
      "filename",
    },

    lualine_x = {
      "location",
    },

    lualine_y = {},
    lualine_z = {},
  },
})

-- transparency
vim.cmd([[
  highlight lualine_a_normal guibg=NONE
  highlight lualine_b_normal guibg=NONE
  highlight lualine_c_normal guibg=NONE
  highlight lualine_x_normal guibg=NONE
  highlight lualine_y_normal guibg=NONE
  highlight lualine_z_normal guibg=NONE
]])
