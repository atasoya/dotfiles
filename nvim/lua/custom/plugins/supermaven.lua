return {
  'supermaven-inc/supermaven-nvim',
  event = 'InsertEnter',
  opts = {
    keymaps = {
      accept_suggestion = '<Tab>',
      clear_suggestion = '<C-]>',
      accept_word = '<C-j>',
    },
    -- Grayed out suggestion color
    color = {
      suggestion_color = '#585858',
      cterm = 244,
    },
    -- Log level for debugging (set to "off" to disable)
    log_level = 'off',
  },
}

