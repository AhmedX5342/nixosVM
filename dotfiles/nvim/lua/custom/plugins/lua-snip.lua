vim.pack.add {
  'https://github.com/L3MON4D3/LuaSnip',
  'https://github.com/rafamadriz/friendly-snippets',
}
require('luasnip').setup()
require('luasnip.loaders.from_vscode').lazy_load()
local ls = require 'luasnip'
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node

ls.add_snippets('javascriptreact', {
  s('rfc', {
    t 'function ',
    i(1, 'Component'),
    t { ' = () => {', '  return (' },
    i(2, '<div></div>'),
    t { '', '  )', '}', '', 'export default ' },
    i(1),
  }),
})
