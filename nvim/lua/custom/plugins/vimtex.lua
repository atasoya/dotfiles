return {
  'lervag/vimtex',
  ft = { 'tex' },
  init = function()
    vim.g.vimtex_view_method = 'skim'
    vim.g.vimtex_compiler_method = 'latexmk'

    -- Silence warnings
    vim.g.vimtex_quickfix_mode = 0

    -- Enable syntax & conceal
    vim.g.tex_conceal = 'abdmg'
    vim.g.vimtex_syntax_enabled = 1
  end,
}
