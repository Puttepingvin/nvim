-- Set <space> as the leader key
-- See `:help mapleader`
--  NOTE: Must happen before plugins are loaded (otherwise wrong leader will be used)
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- Set to true if you have a Nerd Font installed and selected in the terminal
vim.g.have_nerd_font = true

require 'keymaps'
require 'options'
require 'neovide'
require 'custom/lazy'

-- [[ Basic Autocommands ]]
--  See `:help lua-guide-autocommands`

vim.o.background = 'dark'

local c = require('vscode.colors').get_colors()
require('vscode').setup {
  transparent = true,
  italic_comments = true,
  underline_links = true,
  disable_nvimtree_bg = true,
  terminal_colors = true,
  color_overrides = {
    vscLineNumber = '#FFFFFF',
  },
  group_overrides = {
    Cursor = { fg = c.vscDarkBlue, bg = c.vscLightGreen, bold = true },
  },
}
vim.cmd.colorscheme 'vscode'

vim.opt.termguicolors = true

-- The line beneath this is called `modeline`. See `:help modeline`
-- vim: ts=2 sts=2 sw=2 et
