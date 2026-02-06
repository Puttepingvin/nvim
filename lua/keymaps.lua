-- [[ Basic Keymaps ]]
--  See `:help vim.keymap.set()`

-- Set <space> as the leader key
-- See `:help mapleader`
--  NOTE: Must happen before plugins are loaded (otherwise wrong leader will be used)
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- Set to true if you have a Nerd Font installed and selected in the terminal
vim.g.have_nerd_font = true
-- Shorten function name

local keymap = vim.keymap.set

-- Clear highlights on search when pressing <Esc> in normal mode
keymap('n', '<Esc>', '<cmd>nohlsearch<CR>')

-- Remove substitue, we use it for surround
keymap('n', 's', '<nop>')

-- Diagnostic keymaps
vim.keymap.set('n', '<leader>e', vim.diagnostic.setloclist, { desc = 'Open diagnostic [E]rror list' })

-- Exit terminal mode in the builtin terminal with a shortcut that is a bit easier
vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

-- Keybinds to make split navigation easier.
vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })

-- NOTE: Some terminals have colliding keymaps or are not able to send distinct keycodes
-- vim.keymap.set("n", "<C-S-h>", "<C-w>H", { desc = "Move window to the left" })
-- vim.keymap.set("n", "<C-S-l>", "<C-w>L", { desc = "Move window to the right" })
-- vim.keymap.set("n", "<C-S-j>", "<C-w>J", { desc = "Move window to the lower" })
-- vim.keymap.set("n", "<C-S-k>", "<C-w>K", { desc = "Move window to the upper" })

-- Move between buffers
vim.keymap.set('n', '<S-l>', ':bn<CR>')
vim.keymap.set('n', '<S-h>', ':bp<CR>')

-- Resize with arrows
keymap('n', '<C-Up>', ':resize -2<CR>')
keymap('n', '<C-Down>', ':resize +2<CR>')
keymap('n', '<C-Left>', ':vertical resize -2<CR>')
keymap('n', '<C-Right>', ':vertical resize +2<CR>')

-- Paste shouldn't yank, delete into _ register before pasting
keymap('v', 'p', '"_dP')

-- Stay in indent mode
keymap('v', '<', '<gv^')
keymap('v', '>', '>gv^')

-- Terminal --
-- Better terminal navigation
keymap('t', '<C-h>', '<C-\\><C-N><C-w>h')
keymap('t', '<C-j>', '<C-\\><C-N><C-w>j')
keymap('t', '<C-k>', '<C-\\><C-N><C-w>k')
keymap('t', '<C-l>', '<C-\\><C-N><C-w>l')

-- Close current buffer
keymap('n', '<leader>w', ':w<CR>:Bd<CR>')
keymap('n', '<leader>q', ':Bd<CR>')
keymap('n', '<leader>Q', ':Bd!<CR>')

-- Close gracefully
keymap({ 'n', 'v', 'i', 't' }, '<C-z>', '<Esc><Esc>:qa<CR>')

-- Open files
keymap('n', '<leader>od', ':e /mnt/c/doc/daily/' .. os.date '%Y-%m-%d' .. '.md<CR>', { desc = '[O]pen [D]aily' })
keymap('n', '<leader>on', ':enew<CR>', { desc = '[O]pen [N]ew' })

-- Select all
keymap('n', '<C-a>', 'ggVG', { desc = 'Select all' })

-- Search for selection
keymap('v', '<C-f>', 'y/<C-r>0<CR>')
