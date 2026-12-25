-- Laravel: artisan/route/make pickers, smart gf, view/route/config completion, tinker.
-- https://github.com/adalessa/laravel.nvim
return {
  {
    'adalessa/laravel.nvim',
    dependencies = {
      'MunifTanjim/nui.nvim',
      'nvim-lua/plenary.nvim',
      'nvim-neotest/nvim-nio',
    },
    ft = { 'php', 'blade' },
    event = { 'BufEnter composer.json' },
    keys = {
      { '<leader>ll', function() Laravel.pickers.laravel() end, desc = 'Laravel: Picker' },
      { '<leader>la', function() Laravel.pickers.artisan() end, desc = 'Laravel: Artisan' },
      { '<leader>lr', function() Laravel.pickers.routes() end, desc = 'Laravel: Routes' },
      { '<leader>lm', function() Laravel.pickers.make() end, desc = 'Laravel: Make' },
      { '<leader>lc', function() Laravel.pickers.commands() end, desc = 'Laravel: Custom commands' },
      { '<leader>lo', function() Laravel.pickers.resources() end, desc = 'Laravel: Resources' },
      { '<leader>lt', function() Laravel.commands.run 'actions' end, desc = 'Laravel: Code actions' },
      { '<leader>lu', function() Laravel.commands.run 'hub' end, desc = 'Laravel: Artisan hub' },
      { '<leader>lp', function() Laravel.commands.run 'command_center' end, desc = 'Laravel: Command center' },
      {
        'gf',
        function()
          if Laravel.app('gf').cursorOnResource() then
            return "<cmd>lua Laravel.commands.run('gf')<cr>"
          end
          return 'gf'
        end,
        expr = true,
        noremap = true,
        desc = 'Laravel: Go to resource',
      },
    },
    opts = {
      features = {
        pickers = { provider = 'snacks' },
      },
    },
  },
  {
    'folke/which-key.nvim',
    opts = { spec = { { '<leader>l', group = '[L]aravel' } } },
  },
}
