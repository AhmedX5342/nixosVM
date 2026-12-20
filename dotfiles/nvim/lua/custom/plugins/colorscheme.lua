vim.pack.add({
  {
    src = "https://github.com/folke/tokyonight.nvim",
  },
  {
    src = "https://github.com/catppuccin/nvim",
  },
  {
    src = "https://github.com/projekt0n/github-nvim-theme",
  },
})

-- Theme configuration
require("tokyonight").setup({
  style = "night",
  transparent = false,
})

require("catppuccin").setup({
  flavour = "mocha",
  transparent_background = false,
})

-- Available themes
local themes = {
  {
    name = "Tokyo Night",
    colorscheme = "tokyonight-night",
  },
  {
    name = "Catppuccin Mocha",
    colorscheme = "catppuccin-mocha",
  },
  {
    name = "GitHub Dark",
    colorscheme = "github_dark_default",
  },
  {
    name = "GitHub Light",
    colorscheme = "github_light_default",
  },
}

-- State file
local state_file = vim.fn.stdpath("state") .. "/theme"

-- These MUST be declared before functions that use them.
local current_theme = 1
local transparent = false

-- Load saved theme state
local function load_state()
  local file = io.open(state_file, "r")

  if not file then
    return 1, false
  end

  local theme_index = tonumber(file:read("*l"))
  local transparency = file:read("*l")

  file:close()

  -- Validate theme index
  if not theme_index or theme_index < 1 or theme_index > #themes then
    theme_index = 1
  end

  -- Validate transparency value
  transparency = transparency == "true"

  return theme_index, transparency
end

-- Save current theme state
local function save_state()
  vim.fn.mkdir(vim.fn.stdpath("state"), "p")

  local file = io.open(state_file, "w")

  if not file then
    return
  end

  file:write(current_theme .. "\n")
  file:write(tostring(transparent) .. "\n")

  file:close()
end

-- Apply transparency to the main UI
local function apply_transparency()
  local groups = {
    "Normal",
    "NormalNC",
    "SignColumn",
    "EndOfBuffer",
    "LineNr",
    "CursorLineNr",
    "FoldColumn",
    "Folded",
    "StatusLine",
    "StatusLineNC",
    "TabLine",
    "TabLineFill",
    "TabLineSel",
    "WinBar",
    "WinBarNC",
    "NormalFloat",
    "FloatBorder",
  }

  for _, group in ipairs(groups) do
    vim.api.nvim_set_hl(0, group, {
      bg = "NONE",
    })
  end
end

-- Load a theme
local function load_theme(index, notify)
  current_theme = index

  vim.cmd.colorscheme(themes[current_theme].colorscheme)

  if transparent then
    apply_transparency()
  end

  save_state()

  if notify then
    vim.notify(
      "Theme: " .. themes[current_theme].name,
      vim.log.levels.INFO
    )
  end
end

-- Toggle transparency
local function toggle_transparency()
  transparent = not transparent

  if transparent then
    apply_transparency()
  else
    -- Reload the current theme to restore its backgrounds.
    vim.cmd.colorscheme(themes[current_theme].colorscheme)
  end

  save_state()

  vim.notify(
    "Transparency: " .. (transparent and "ON" or "OFF"),
    vim.log.levels.INFO
  )
end

-- Cycle to the next theme
local function next_theme()
  current_theme = current_theme % #themes + 1
  load_theme(current_theme, true)
end

-- Cycle to the previous theme
local function previous_theme()
  current_theme = (current_theme - 2) % #themes + 1
  load_theme(current_theme, true)
end

-- Theme keymaps
vim.keymap.set("n", "tn", next_theme, {
  desc = "Next theme",
})

vim.keymap.set("n", "tp", previous_theme, {
  desc = "Previous theme",
})

vim.keymap.set("n", "tt", toggle_transparency, {
  desc = "Toggle transparency",
})

-- Restore saved state
current_theme, transparent = load_state()

-- Apply the saved theme without showing a notification
load_theme(current_theme, false)
