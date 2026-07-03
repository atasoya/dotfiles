return {
  {
    'GCBallesteros/jupytext.nvim',
    lazy = false,
    opts = {
      style = 'percent',
      output_extension = 'py',
      force_ft = 'python',
    },
  },

  {
    'benlubas/molten-nvim',
    version = '^1.0.0',
    lazy = false,
    build = ':UpdateRemotePlugins',
    dependencies = {
      '3rd/image.nvim',
    },
    init = function()
      vim.g.molten_auto_open_output = false
      vim.g.molten_image_provider = 'image.nvim'
      vim.g.molten_output_win_max_height = 16
      vim.g.molten_wrap_output = true
      vim.g.molten_virt_text_output = true
      vim.g.molten_virt_text_max_lines = 8
    end,
    keys = {
      { '<leader>ji', '<cmd>MoltenInit<CR>', desc = '[J]upyter [I]nit kernel' },
      { '<leader>jl', '<cmd>MoltenEvaluateLine<CR>', desc = '[J]upyter run [L]ine' },
      { '<leader>jv', ':<C-u>MoltenEvaluateVisual<CR>gv', mode = 'v', desc = '[J]upyter run [V]isual' },
      { '<leader>jo', '<cmd>noautocmd MoltenEnterOutput<CR>', desc = '[J]upyter [O]pen output' },
      { '<leader>jh', '<cmd>MoltenHideOutput<CR>', desc = '[J]upyter [H]ide output' },
      { '<leader>jI', '<cmd>MoltenInfo<CR>', desc = '[J]upyter kernel [I]nfo' },
      { '<leader>jx', '<cmd>MoltenInterrupt<CR>', desc = '[J]upyter interrupt execution' },
    },
  },

  {
    '3rd/image.nvim',
    build = false,
    opts = {
      backend = 'kitty',
      processor = 'magick_cli',
      integrations = {
        markdown = {
          enabled = false,
        },
      },
      max_height_window_percentage = 50,
      window_overlap_clear_enabled = true,
    },
  },

  {
    'GCBallesteros/NotebookNavigator.nvim',
    dependencies = {
      'benlubas/molten-nvim',
    },
    event = 'VeryLazy',
    opts = {
      repl_provider = 'molten',
      syntax_highlight = true,
      cell_markers = {
        python = '# %%',
      },
    },
    keys = {
      { ']j', function() require('notebook-navigator').move_cell 'd' end, desc = '[J]upyter next cell' },
      { '[j', function() require('notebook-navigator').move_cell 'u' end, desc = '[J]upyter previous cell' },
      { '<leader>jr', function() require('notebook-navigator').run_cell() end, desc = '[J]upyter [R]un cell' },
      { '<leader>jR', function() require('notebook-navigator').run_and_move() end, desc = '[J]upyter run cell and move' },
      { '<leader>ja', function() require('notebook-navigator').run_all_cells() end, desc = '[J]upyter run [A]ll cells' },
      { '<leader>jA', function() require('notebook-navigator').add_cell_above() end, desc = '[J]upyter add cell above' },
      { '<leader>jb', function() require('notebook-navigator').add_cell_below() end, desc = '[J]upyter add cell [B]elow' },
    },
  },
}
