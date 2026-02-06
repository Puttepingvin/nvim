return { -- Allows for opening the terminal with a shortcut
  'akinsho/toggleterm.nvim',
  version = '*',
  config = function()
    require('toggleterm').setup {
      open_mapping = [[<C-q>]],
      autochdir = true,
    }
  end,
}
