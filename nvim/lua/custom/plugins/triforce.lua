-- Triforce - coding time, language stats and activity heatmap
return {
  'gisketch/triforce.nvim',
  dependencies = { 'nvzone/volt' },
  event = 'VeryLazy', -- load every session, not only when the key is pressed
  keys = {
    { '<leader>tp', function() require('triforce').show_profile() end, desc = '[T]riforce [P]rofile' },
  },
  opts = {},
}
