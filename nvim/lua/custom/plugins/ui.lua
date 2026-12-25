local diagnostic_icons = {
  error = '\u{f057} ',
  warn = '\u{f071} ',
  info = '\u{f05a} ',
  hint = '\u{f0335} ',
}

return {
  {
    'nvim-lualine/lualine.nvim',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    event = 'VeryLazy',
    opts = {
      options = {
        theme = 'rose-pine',
        globalstatus = true,
        component_separators = { left = '│', right = '│' },
        section_separators = { left = '', right = '' },
        disabled_filetypes = { statusline = { 'snacks_dashboard' } },
      },
      sections = {
        lualine_a = { { 'mode', fmt = string.upper } },
        lualine_b = { 'branch', { 'diff', symbols = { added = '+', modified = '~', removed = '-' } } },
        lualine_c = {
          {
            'filename',
            path = 1,
            symbols = { modified = '●', readonly = '\u{f023}', unnamed = '[No Name]', newfile = '[New]' },
          },
        },
        lualine_x = {
          { 'diagnostics', sources = { 'nvim_diagnostic' }, symbols = diagnostic_icons },
          { 'lsp_status', icon = '\u{f085}', symbols = { done = '', separator = ' ' } },
          'filetype',
        },
        lualine_y = { 'progress' },
        lualine_z = { 'location' },
      },
      extensions = { 'lazy', 'quickfix', 'man' },
    },
  },

  {
    'akinsho/bufferline.nvim',
    version = '*',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    event = 'VeryLazy',
    keys = {
      { '[b', '<cmd>BufferLineCyclePrev<CR>', desc = 'Previous buffer' },
      { ']b', '<cmd>BufferLineCycleNext<CR>', desc = 'Next buffer' },
      { '<leader>nb', '<cmd>BufferLineCycleNext<CR>', desc = 'Next buffer' },
      { '<leader>bp', '<cmd>BufferLinePick<CR>', desc = '[P]ick buffer' },
      { '<leader>bd', function() Snacks.bufdelete() end, desc = '[D]elete buffer' },
      { '<leader>bo', function() Snacks.bufdelete.other() end, desc = 'Delete [O]ther buffers' },
    },
    opts = function()
      return {
        highlights = require 'rose-pine.plugins.bufferline',
        options = {
          mode = 'buffers',
          diagnostics = 'nvim_lsp',
          separator_style = { ' ', ' ' },
          indicator = { style = 'none' },
          always_show_bufferline = true,
          show_buffer_close_icons = false,
          show_close_icon = false,
          color_icons = false,
          close_command = function(n) Snacks.bufdelete(n) end,
          diagnostics_indicator = function(count, level)
            local icon = diagnostic_icons[level == 'warning' and 'warn' or level] or ''
            return ' ' .. icon .. count
          end,
          offsets = {
            { filetype = 'snacks_layout_box', text = '', separator = true },
          },
        },
      }
    end,
  },

  { -- Breadcrumbs in the winbar: file path, then the symbol under the cursor
    'Bekaboo/dropbar.nvim',
    event = 'BufReadPost',
    keys = {
      { '<leader>;', function() require('dropbar.api').pick() end, desc = 'Pick breadcrumb' },
    },
    opts = {},
  },
}
