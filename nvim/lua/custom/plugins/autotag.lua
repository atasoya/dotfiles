return {
  {
    'windwp/nvim-ts-autotag',
    event = 'VeryLazy',
    config = function()
      require('nvim-ts-autotag').setup { aliases = { blade = 'html' } }
    end,
  },
}
