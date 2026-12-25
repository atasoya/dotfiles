-- snacks.nvim: one UI for picking, browsing, notifying and the start screen.
-- Replaces telescope, neo-tree, alpha, indent-blankline and lazygit.nvim.
-- https://github.com/folke/snacks.nvim

-- The start screen is an index card: a typed title row, the drawer it opens on.
local function card()
  local width = 50
  local function row(left, right)
    local gap = width - 4 - vim.fn.strdisplaywidth(left) - vim.fn.strdisplaywidth(right or '')
    return '│ ' .. left .. string.rep(' ', math.max(gap, 1)) .. (right or '') .. ' │'
  end
  local v = vim.version()
  local cwd = vim.fn.fnamemodify(vim.fn.getcwd(), ':~')
  if vim.fn.strdisplaywidth(cwd) > width - 16 then
    cwd = '…' .. cwd:sub(-(width - 17))
  end
  return table.concat({
    '┌' .. string.rep('─', width - 2) .. '┐',
    row('N E O V I M', string.format('%d.%d.%d', v.major, v.minor, v.patch)),
    '├' .. string.rep('─', width - 2) .. '┤',
    row('drawer', cwd),
    row('filed', os.date '%d %b %Y'),
    '└' .. string.rep('─', width - 2) .. '┘',
  }, '\n')
end

return {
  'folke/snacks.nvim',
  priority = 1000,
  lazy = false,
  ---@type snacks.Config
  opts = {
    bigfile = { enabled = true },
    quickfile = { enabled = true },
    input = { enabled = true },
    notifier = { enabled = true, timeout = 3000 },
    indent = {
      enabled = true,
      animate = { enabled = false }, -- state changes snap, they don't ease
      scope = { enabled = true },
    },
    picker = {
      enabled = true,
      ui_select = true,
      sources = {
        explorer = { hidden = true, ignored = true },
      },
    },
    explorer = { enabled = true, replace_netrw = true },
    lazygit = { enabled = true },
    dashboard = {
      enabled = true,
      width = 50,
      preset = {
        header = card(),
        keys = {
          { icon = '\u{f15b} ', key = 'f', desc = 'Find file', action = ':lua Snacks.picker.files()' },
          { icon = '\u{f016} ', key = 'n', desc = 'New file', action = ':ene | startinsert' },
          { icon = '\u{f1da} ', key = 'r', desc = 'Recent files', action = ':lua Snacks.picker.recent()' },
          { icon = '\u{f002} ', key = 'g', desc = 'Find text', action = ':lua Snacks.picker.grep()' },
          { icon = '\u{f07c} ', key = 'e', desc = 'Explorer', action = ':lua Snacks.explorer()' },
          { icon = '\u{f013} ', key = 'c', desc = 'Configuration', action = ':lua Snacks.picker.files({ cwd = vim.fn.stdpath("config") })' },
          { icon = '󰒲 ', key = 'l', desc = 'Lazy', action = ':Lazy' },
          { icon = '\u{f011} ', key = 'q', desc = 'Quit', action = ':qa' },
        },
      },
      sections = {
        { section = 'header', padding = 2 },
        { section = 'keys', gap = 0, padding = 2 },
        { title = 'Recent here', section = 'recent_files', cwd = true, limit = 6, indent = 2, padding = 2 },
        { title = 'Projects', section = 'projects', limit = 4, indent = 2, padding = 2 },
        { text = { "Everything is hard until once it isn't, just keep going.", hl = 'SnacksDashboardFooter' }, align = 'center' },
      },
    },
  },
  keys = {
    -- Search
    { '<leader>sh', function() Snacks.picker.help() end, desc = '[S]earch [H]elp' },
    { '<leader>sk', function() Snacks.picker.keymaps() end, desc = '[S]earch [K]eymaps' },
    { '<leader>sf', function() Snacks.picker.files() end, desc = '[S]earch [F]iles' },
    { '<leader>ss', function() Snacks.picker.pickers() end, desc = '[S]earch [S]elect picker' },
    { '<leader>sw', function() Snacks.picker.grep_word() end, desc = '[S]earch current [W]ord', mode = { 'n', 'x' } },
    { '<leader>sg', function() Snacks.picker.grep() end, desc = '[S]earch by [G]rep' },
    { '<leader>sd', function() Snacks.picker.diagnostics() end, desc = '[S]earch [D]iagnostics' },
    { '<leader>sr', function() Snacks.picker.resume() end, desc = '[S]earch [R]esume' },
    { '<leader>s.', function() Snacks.picker.recent() end, desc = '[S]earch Recent Files ("." for repeat)' },
    { '<leader>s/', function() Snacks.picker.grep_buffers() end, desc = '[S]earch [/] in Open Files' },
    { '<leader>sn', function() Snacks.picker.files { cwd = vim.fn.stdpath 'config' } end, desc = '[S]earch [N]eovim files' },
    { '<leader>su', function() Snacks.picker.undo() end, desc = '[S]earch [U]ndo history' },
    { '<leader>sN', function() Snacks.picker.notifications() end, desc = '[S]earch [N]otifications' },
    { '<leader><leader>', function() Snacks.picker.buffers() end, desc = '[ ] Find existing buffers' },
    { '<leader>/', function() Snacks.picker.lines() end, desc = '[/] Fuzzily search in current buffer' },
    -- Explorer
    { '<leader>e', function() Snacks.explorer() end, desc = '[E]xplorer' },
    -- Git
    { '<leader>gg', function() Snacks.lazygit() end, desc = 'Lazy[G]it' },
    { '<leader>gf', function() Snacks.lazygit.log_file() end, desc = '[G]it log for [F]ile' },
    { '<leader>gl', function() Snacks.lazygit.log() end, desc = '[G]it [L]og' },
    { '<leader>gb', function() Snacks.git.blame_line() end, desc = '[G]it [B]lame line' },
    { '<leader>gB', function() Snacks.gitbrowse() end, desc = '[G]it [B]rowse', mode = { 'n', 'x' } },
    -- Toggles and terminal
    { '<leader>tz', function() Snacks.zen() end, desc = '[T]oggle [Z]en' },
    { '<c-/>', function() Snacks.terminal() end, desc = 'Toggle terminal', mode = { 'n', 't' } },
    { '<leader>cc', function() Snacks.terminal.toggle('claude', { win = { position = 'right', width = 0.4 } }) end, desc = '[C]laude [C]ode' },
  },
}
