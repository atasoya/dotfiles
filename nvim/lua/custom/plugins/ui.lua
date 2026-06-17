return {
  {
    'nvim-lualine/lualine.nvim',
    dependencies = {
      { 'nvim-tree/nvim-web-devicons', enabled = vim.g.have_nerd_font },
    },
    event = 'VeryLazy',
    opts = {
      options = {
        theme = 'tokyonight',
        globalstatus = true,
        icons_enabled = vim.g.have_nerd_font,
        component_separators = { left = '│', right = '│' },
        section_separators = { left = '', right = '' },
        disabled_filetypes = {
          statusline = { 'alpha', 'dashboard' },
          winbar = {},
        },
      },
      sections = {
        lualine_a = { 'mode' },
        lualine_b = { 'branch', 'diff' },
        lualine_c = {
          {
            'filename',
            path = 1,
            symbols = {
              modified = vim.g.have_nerd_font and '●' or '[+]',
              readonly = vim.g.have_nerd_font and '' or '[RO]',
              unnamed = '[No Name]',
              newfile = '[New]',
            },
          },
        },
        lualine_x = {
          {
            'diagnostics',
            sources = { 'nvim_diagnostic' },
            symbols = vim.g.have_nerd_font and {
              error = ' ',
              warn = ' ',
              info = ' ',
              hint = '󰌵 ',
            } or {
              error = 'E:',
              warn = 'W:',
              info = 'I:',
              hint = 'H:',
            },
          },
          'encoding',
          'filetype',
        },
        lualine_y = { 'progress' },
        lualine_z = { 'location' },
      },
      inactive_sections = {
        lualine_a = {},
        lualine_b = {},
        lualine_c = { 'filename' },
        lualine_x = { 'location' },
        lualine_y = {},
        lualine_z = {},
      },
      extensions = { 'lazy', 'neo-tree' },
    },
  },

  {
    'akinsho/bufferline.nvim',
    version = '*',
    dependencies = {
      { 'nvim-tree/nvim-web-devicons', enabled = vim.g.have_nerd_font },
    },
    event = 'VeryLazy',
    keys = {
      { '[b', '<cmd>BufferLineCyclePrev<CR>', desc = 'Bufferline: Previous buffer' },
      { ']b', '<cmd>BufferLineCycleNext<CR>', desc = 'Bufferline: Next buffer' },
      { '<leader>nb', '<cmd>BufferLineCycleNext<CR>', desc = 'Bufferline: Next buffer' },
      { '<leader>bp', '<cmd>BufferLinePick<CR>', desc = 'Bufferline: [P]ick buffer' },
    },
    opts = {
      options = {
        mode = 'buffers',
        diagnostics = 'nvim_lsp',
        separator_style = 'thin',
        always_show_bufferline = true,
        show_buffer_close_icons = false,
        show_close_icon = false,
        color_icons = vim.g.have_nerd_font,
        diagnostics_indicator = function(count, level)
          local icons = vim.g.have_nerd_font
              and {
                error = ' ',
                warning = ' ',
                info = ' ',
                hint = '󰌵 ',
              }
            or {
              error = 'E:',
              warning = 'W:',
              info = 'I:',
              hint = 'H:',
            }

          return ' ' .. (icons[level] or '') .. count
        end,
        offsets = {
          {
            filetype = 'neo-tree',
            text = 'Explorer',
            text_align = 'center',
            separator = true,
          },
        },
      },
    },
  },
}
