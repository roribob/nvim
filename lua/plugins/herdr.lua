-- The Herdr desktop app brings its own herdr-nvim Lua on nvim's runtimepath
-- (when the Files panel opens a tab's nvim). The ChmaraX/herdr-nvim plugin is
-- for the herdr TUI, and lazy puts it ahead of the app's runtime, where its
-- old copy talks to `herdr agent list` instead of the app: no agents found.
-- Keep it out while using the app; re-add it to drive the herdr TUI.

-- https://github.com/aimdevlee/herdr-nvim-nav
local nvimNav = {
  "aimdevlee/herdr-nvim-nav",
  -- dependencies = { 'christoomey/vim-tmux-navigator' }, -- omit if with_tmux = false
  config = function()
    require("herdr-nvim-nav").setup()
  end,
}

return {
  nvimNav,
}
