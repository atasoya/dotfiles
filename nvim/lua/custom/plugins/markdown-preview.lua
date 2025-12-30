return {
  'iamcco/markdown-preview.nvim',
  cmd = { 'MarkdownPreviewToggle', 'MarkdownPreview', 'MarkdownPreviewStop' },
  ft = { 'markdown' },
  build = 'cd app && npm install',
  keys = {
    { '<leader>mp', ':MarkdownPreviewToggle<CR>', desc = '[M]arkdown [P]review' },
  },
}

