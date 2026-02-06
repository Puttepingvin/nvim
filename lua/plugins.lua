return {
  'tpope/vim-sleuth', -- Detect tabstop and shiftwidth automatically

  -- Highlight todo, notes, etc in comments
  { 'folke/todo-comments.nvim', event = 'VimEnter', dependencies = { 'nvim-lua/plenary.nvim' }, opts = { signs = false } },

  { --Scroll bar
    'petertriho/nvim-scrollbar',
    config = function()
      require('scrollbar').setup {}
    end,
  },

  --Allows binding a better bd
  { 'moll/vim-bbye', version = '*' },

  { -- Matches brackets auto
    'windwp/nvim-autopairs',
    event = 'InsertEnter',
    config = true,
  },

  { -- Color scheme
    'Mofiqul/vscode.nvim',
    lazy = false,
    priority = 1000,
    opts = {},
  },
}
