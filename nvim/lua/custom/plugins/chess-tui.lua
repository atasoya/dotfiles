return {
  {
    'folke/which-key.nvim',
    optional = true,
    keys = {
      {
        '<leader>che',
        function()
          local width = math.floor(vim.o.columns * 0.9)
          local height = math.floor(vim.o.lines * 0.9)
          local row = math.floor((vim.o.lines - height) / 2)
          local col = math.floor((vim.o.columns - width) / 2)

          local buf = vim.api.nvim_create_buf(false, true)
          vim.api.nvim_open_win(buf, true, {
            relative = 'editor',
            width = width,
            height = height,
            row = row,
            col = col,
            style = 'minimal',
            border = 'rounded',
          })

          vim.fn.termopen 'chess-tui'
          vim.cmd 'startinsert'
        end,
        desc = 'Open [C][H][E]ss TUI',
      },
    },
  },
}
