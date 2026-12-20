vim.pack.add({
  {
    src = "https://github.com/karb94/neoscroll.nvim",
  },
})

require("neoscroll").setup({
  hide_cursor = true,
  duration_multiplier = 1.0,
  easing = "quadratic",
  pre_hook = nil,
  post_hook = nil,
  respect_scrolloff = false,
  cursor_scrolls_alone = true,
})

local neoscroll = require("neoscroll")

local mappings = {
  ["<C-u>"] = function()
    neoscroll.ctrl_u({
      duration = 250,
      easing = "quadratic",
    })
  end,

  ["<C-d>"] = function()
    neoscroll.ctrl_d({
      duration = 250,
      easing = "quadratic",
    })
  end,

  ["<C-b>"] = function()
    neoscroll.ctrl_b({
      duration = 350,
      easing = "quadratic",
    })
  end,

  ["<C-f>"] = function()
    neoscroll.ctrl_f({
      duration = 350,
      easing = "quadratic",
    })
  end,

  ["<C-y>"] = function()
    neoscroll.scroll(-0.1, {
      move_cursor = true,
      duration = 100,
    })
  end,

  ["<C-e>"] = function()
    neoscroll.scroll(0.1, {
      move_cursor = true,
      duration = 100,
    })
  end,

  ["zt"] = function()
    neoscroll.zt({
      half_win_duration = 250,
      easing = "sine",
    })
  end,

  ["zz"] = function()
    neoscroll.zz({
      half_win_duration = 250,
      easing = "sine",
    })
  end,

  ["zb"] = function()
    neoscroll.zb({
      half_win_duration = 250,
      easing = "sine",
    })
  end,
}

for key, func in pairs(mappings) do
  vim.keymap.set("n", key, func)
end
