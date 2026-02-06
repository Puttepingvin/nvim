local harpoon_files = require 'harpoon_files'

return {
  'nvim-lualine/lualine.nvim',
  dependencies = { 'nvim-tree/nvim-web-devicons' },
  config = function()
    require('lualine').setup {
      options = {
        always_show_tabline = true,
        theme = 'OceanicNext',
      },
      tabline = {
        lualine_a = { 'filename' },
        lualine_b = { harpoon_files.lualine_component },
        lualine_c = {
          function()
            local out = ''
            local curr = vim.api.nvim_get_current_buf()
            for _, buf in ipairs(vim.api.nvim_list_bufs()) do
              if vim.api.nvim_buf_get_option(buf, 'modified') and buf ~= curr then
                local new = vim.api.nvim_buf_get_name(buf):match '^.+/(.+)$' -- any message or icon
                if out == '' then
                  out = out .. new
                else
                  out = out .. ' - ' .. new
                end
              end
            end
            return out
          end,
        },
        lualine_x = {},
        lualine_y = {},
        lualine_z = { 'lsp_status' },
      },
      sections = {
        lualine_a = { 'mode' },
        lualine_b = { 'branch', 'diff', 'diagnostics' },
        lualine_c = { { 'filename', path = 1 } },
        lualine_x = { 'encoding', 'fileformat', 'filetype' },
        lualine_y = { 'progress' },
        lualine_z = { 'location' },
      },
    }
  end,
}
