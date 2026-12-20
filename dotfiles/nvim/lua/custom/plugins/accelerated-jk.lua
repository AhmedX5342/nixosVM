vim.pack.add {
  {
    src = 'https://github.com/rainbowhxch/accelerated-jk.nvim',
  },
}

-- require('accelerated-jk').setup {
--   mode = 'time_driven',
--   enable_deceleration = false,
--
--   acceleration_motions = {},
--
--   -- Higher = acceleration kicks in later
--   acceleration_limit = 400,
--
--   -- Much slower acceleration
--   acceleration_table = {
--     2,
--     2,
--     4,
--     4,
--     6,
--     8,
--     8
--   },
-- }
--
-- vim.keymap.set('n', 'j', '<Plug>(accelerated_jk_gj)', {
--   silent = true,
-- })
--
-- vim.keymap.set('n', 'k', '<Plug>(accelerated_jk_gk)', {
--   silent = true,
-- })
--
