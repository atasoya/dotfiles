-- AI inline completion (gray ghost text) via the MiMo token plan.
-- Key comes from $MIMO_API_KEY (fish/conf.d/mimo.fish reads it from Keychain).
-- Manual only: <C-l> asks for a suggestion (press again to cycle), <A-[> previous
-- <Tab> accept (wired in blink's keymap, init.lua) · <C-j> word · <A-a> line · <C-]> dismiss
-- Switch backend at runtime: :Minuet change_provider <name> / :Minuet change_model
return {
  'milanglacier/minuet-ai.nvim',
  event = 'InsertEnter',
  cmd = 'Minuet',
  opts = {
    provider = 'openai_fim_compatible',
    n_completions = 1,
    context_window = 8000,
    request_timeout = 4,
    virtualtext = {
      auto_trigger_ft = {}, -- never automatic; request with <C-l>
      keymap = {
        accept_word = '<C-j>',
        accept_line = '<A-a>',
        next = '<C-l>', -- request a suggestion, or cycle to the next one
        prev = '<A-[>',
        dismiss = '<C-]>',
      },
    },
    provider_options = {
      -- MiMo's /v1/completions supports fill-in-the-middle; no reasoning tokens.
      openai_fim_compatible = {
        name = 'MiMo',
        end_point = 'https://token-plan-sgp.xiaomimimo.com/v1/completions',
        api_key = 'MIMO_API_KEY',
        model = 'mimo-v2.6-flash',
        stream = true,
        optional = { max_tokens = 128, stop = { '\n' } }, -- current line only
      },
      -- Same plan via chat, for :Minuet change_provider openai_compatible
      openai_compatible = {
        name = 'MiMo',
        end_point = 'https://token-plan-sgp.xiaomimimo.com/v1/chat/completions',
        api_key = 'MIMO_API_KEY',
        model = 'mimo-v2.6-flash',
        stream = true,
        optional = { max_tokens = 128, stop = { '\n' }, thinking = { type = 'disabled' } },
      },
    },
  },
}
