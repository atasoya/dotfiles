return {
  { -- Add indentation guides even on blank lines
    'lukas-reineke/indent-blankline.nvim',
    -- Enable `lukas-reineke/indent-blankline.nvim`
    -- See `:help ibl`
    main = 'ibl',
    -- Only enable for Ruby files
    ft = { 'ruby', 'eruby' },
    opts = {
      -- Enable indent guides for Ruby files
      indent = {
        char = '│', -- Character to use for indent guide
        tab_char = '│',
      },
      -- Disable scope indicators - just use color differences
      scope = {
        enabled = false,
      },
    },
  },
}
