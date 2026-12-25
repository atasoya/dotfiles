-- Card Catalogue: the editor as a drawer of the same cabinet as the SketchyBar bar
-- (see ~/.config/sketchybar/DESIGN.md). Flat oak ground, manila text, brass structure.
-- Syntax stays mostly in the manila/brass family; colour is reserved for meaning:
-- lamp green for literals, violet stamp ink for constants and search, red for errors.

local M = {}

M.palette = {
  oak = '#2b211b', -- ground
  oak_shelf = '#231b16', -- sidebars, statusline: the cabinet frame around the drawer
  oak_raised = '#352a22', -- cursorline, floats
  oak_visual = '#4b3c30', -- selection
  oak_track = '#5a4a3c', -- borders, guides, empty rules
  line_nr = '#7d6a55', -- gutter numbers (3:1, non-essential)
  ink_dim = '#a8977a', -- comments, secondary text (5.5:1)
  manila = '#e9dcc0', -- text
  manila_filed = '#d8c9a8', -- slip backgrounds
  manila_pulled = '#f3e8cf', -- emphasis, focused slip
  ink = '#2b211b', -- text printed on a slip
  brass = '#b08d57', -- keywords, frames
  brass_light = '#d6b47c', -- types, warnings
  copper = '#d08a5c', -- builtins, special
  lamp = '#9fae7a', -- strings, git add (banker's lamp green)
  violet = '#5b4a8a', -- stamp fill
  violet_ink = '#b3a3e6', -- constants, info, search ink
  red = '#b23a2e', -- urgent fill
  red_text = '#e8705b', -- errors on oak
}

function M.highlights(p)
  return {
    -- Editor
    Normal = { fg = p.manila, bg = p.oak },
    NormalNC = { fg = p.manila, bg = p.oak },
    NormalFloat = { fg = p.manila, bg = p.oak_raised },
    FloatBorder = { fg = p.brass, bg = p.oak_raised },
    FloatTitle = { fg = p.ink, bg = p.manila_filed, bold = true },
    FloatFooter = { fg = p.ink_dim, bg = p.oak_raised },
    Cursor = { fg = p.oak, bg = p.manila_pulled },
    CursorLine = { bg = p.oak_raised },
    CursorColumn = { bg = p.oak_raised },
    ColorColumn = { bg = p.oak_raised },
    LineNr = { fg = p.line_nr },
    LineNrAbove = { fg = p.line_nr },
    LineNrBelow = { fg = p.line_nr },
    CursorLineNr = { fg = p.manila_pulled, bold = true },
    SignColumn = { bg = p.oak },
    FoldColumn = { fg = p.line_nr },
    Folded = { fg = p.ink_dim, bg = p.oak_raised },
    VertSplit = { fg = p.oak_track },
    WinSeparator = { fg = p.oak_track },
    EndOfBuffer = { fg = p.oak },
    NonText = { fg = p.oak_track },
    Whitespace = { fg = p.oak_track },
    SpecialKey = { fg = p.oak_track },
    Conceal = { fg = p.ink_dim },
    Visual = { bg = p.oak_visual },
    VisualNOS = { bg = p.oak_visual },
    Search = { fg = p.manila_pulled, bg = p.violet },
    CurSearch = { fg = p.manila_pulled, bg = p.red, bold = true },
    IncSearch = { link = 'CurSearch' },
    Substitute = { link = 'CurSearch' },
    MatchParen = { fg = p.manila_pulled, bg = p.oak_track, bold = true },
    Directory = { fg = p.brass_light },
    Title = { fg = p.manila_pulled, bold = true },
    Question = { fg = p.lamp },
    MoreMsg = { fg = p.lamp },
    ModeMsg = { fg = p.manila, bold = true },
    MsgArea = { fg = p.manila },
    ErrorMsg = { fg = p.red_text, bold = true },
    WarningMsg = { fg = p.brass_light },
    StatusLine = { fg = p.manila, bg = p.oak_shelf },
    StatusLineNC = { fg = p.ink_dim, bg = p.oak_shelf },
    TabLine = { fg = p.ink_dim, bg = p.oak_shelf },
    TabLineFill = { bg = p.oak_shelf },
    TabLineSel = { fg = p.red, bg = p.manila_pulled, bold = true },
    WinBar = { fg = p.ink_dim, bg = p.oak },
    WinBarNC = { fg = p.line_nr, bg = p.oak },
    Pmenu = { fg = p.manila, bg = p.oak_raised },
    PmenuSel = { fg = p.ink, bg = p.manila_filed, bold = true },
    PmenuSbar = { bg = p.oak_raised },
    PmenuThumb = { bg = p.oak_track },
    PmenuKind = { fg = p.brass, bg = p.oak_raised },
    PmenuExtra = { fg = p.ink_dim, bg = p.oak_raised },
    WildMenu = { link = 'PmenuSel' },
    QuickFixLine = { bg = p.oak_visual, bold = true },
    SpellBad = { sp = p.red_text, undercurl = true },
    SpellCap = { sp = p.brass_light, undercurl = true },
    SpellLocal = { sp = p.violet_ink, undercurl = true },
    SpellRare = { sp = p.violet_ink, undercurl = true },

    -- Syntax: a typed card, not a fruit bowl
    Comment = { fg = p.ink_dim },
    Constant = { fg = p.violet_ink },
    String = { fg = p.lamp },
    Character = { fg = p.lamp },
    Number = { fg = p.violet_ink },
    Boolean = { fg = p.violet_ink },
    Float = { fg = p.violet_ink },
    Identifier = { fg = p.manila },
    Function = { fg = p.manila_pulled, bold = true },
    Statement = { fg = p.brass },
    Keyword = { fg = p.brass },
    Conditional = { fg = p.brass },
    Repeat = { fg = p.brass },
    Label = { fg = p.brass },
    Exception = { fg = p.brass },
    Operator = { fg = p.ink_dim },
    PreProc = { fg = p.copper },
    Include = { fg = p.brass },
    Define = { fg = p.copper },
    Macro = { fg = p.copper },
    Type = { fg = p.brass_light },
    StorageClass = { fg = p.brass },
    Structure = { fg = p.brass_light },
    Typedef = { fg = p.brass_light },
    Special = { fg = p.copper },
    SpecialChar = { fg = p.copper },
    Tag = { fg = p.brass_light },
    Delimiter = { fg = p.ink_dim },
    SpecialComment = { fg = p.ink_dim, bold = true },
    Debug = { fg = p.copper },
    Underlined = { underline = true },
    Error = { fg = p.red_text },
    Todo = { fg = p.ink, bg = p.brass, bold = true },
    Added = { fg = p.lamp },
    Changed = { fg = p.brass_light },
    Removed = { fg = p.red_text },

    -- Treesitter
    ['@variable'] = { fg = p.manila },
    ['@variable.builtin'] = { fg = p.copper },
    ['@variable.parameter'] = { fg = p.manila },
    ['@variable.member'] = { fg = p.manila },
    ['@property'] = { fg = p.manila },
    ['@constant'] = { fg = p.violet_ink },
    ['@constant.builtin'] = { fg = p.violet_ink },
    ['@module'] = { fg = p.brass_light },
    ['@string'] = { link = 'String' },
    ['@string.escape'] = { fg = p.copper },
    ['@string.regexp'] = { fg = p.copper },
    ['@string.special.url'] = { fg = p.violet_ink, underline = true },
    ['@function'] = { link = 'Function' },
    ['@function.builtin'] = { fg = p.copper },
    ['@function.call'] = { fg = p.manila_pulled },
    ['@function.method.call'] = { fg = p.manila_pulled },
    ['@constructor'] = { fg = p.brass_light },
    ['@keyword'] = { link = 'Keyword' },
    ['@keyword.return'] = { fg = p.brass, bold = true },
    ['@type'] = { link = 'Type' },
    ['@type.builtin'] = { fg = p.brass_light },
    ['@attribute'] = { fg = p.copper },
    ['@punctuation'] = { fg = p.ink_dim },
    ['@punctuation.bracket'] = { fg = p.ink_dim },
    ['@punctuation.delimiter'] = { fg = p.ink_dim },
    ['@tag'] = { fg = p.brass },
    ['@tag.attribute'] = { fg = p.brass_light },
    ['@tag.delimiter'] = { fg = p.ink_dim },
    ['@comment.todo'] = { link = 'Todo' },
    ['@comment.note'] = { fg = p.ink, bg = p.violet_ink, bold = true },
    ['@comment.warning'] = { fg = p.ink, bg = p.brass_light, bold = true },
    ['@comment.error'] = { fg = p.manila_pulled, bg = p.red, bold = true },
    ['@markup.heading'] = { fg = p.manila_pulled, bold = true },
    ['@markup.strong'] = { bold = true },
    ['@markup.italic'] = { italic = true },
    ['@markup.link'] = { fg = p.violet_ink },
    ['@markup.link.url'] = { fg = p.violet_ink, underline = true },
    ['@markup.raw'] = { fg = p.lamp },
    ['@markup.list'] = { fg = p.brass },
    ['@markup.quote'] = { fg = p.ink_dim },
    ['@diff.plus'] = { fg = p.lamp },
    ['@diff.minus'] = { fg = p.red_text },
    ['@diff.delta'] = { fg = p.brass_light },
    ['@lsp.type.parameter'] = { fg = p.manila },
    ['@lsp.type.namespace'] = { fg = p.brass_light },

    -- Diagnostics
    DiagnosticError = { fg = p.red_text },
    DiagnosticWarn = { fg = p.brass_light },
    DiagnosticInfo = { fg = p.violet_ink },
    DiagnosticHint = { fg = p.ink_dim },
    DiagnosticOk = { fg = p.lamp },
    DiagnosticUnderlineError = { sp = p.red_text, undercurl = true },
    DiagnosticUnderlineWarn = { sp = p.brass_light, undercurl = true },
    DiagnosticUnderlineInfo = { sp = p.violet_ink, undercurl = true },
    DiagnosticUnderlineHint = { sp = p.ink_dim, undercurl = true },
    DiagnosticVirtualTextError = { fg = p.red_text, bg = '#3a241e' },
    DiagnosticVirtualTextWarn = { fg = p.brass_light, bg = '#3a2e20' },
    DiagnosticVirtualTextInfo = { fg = p.violet_ink, bg = '#322a33' },
    DiagnosticVirtualTextHint = { fg = p.ink_dim, bg = p.oak_raised },
    LspReferenceText = { bg = p.oak_visual },
    LspReferenceRead = { bg = p.oak_visual },
    LspReferenceWrite = { bg = p.oak_visual, underline = true },
    LspInlayHint = { fg = p.line_nr, bg = p.oak_raised },
    LspSignatureActiveParameter = { fg = p.manila_pulled, bg = p.oak_visual, bold = true },

    -- Diff and git
    DiffAdd = { bg = '#2f3424' },
    DiffChange = { bg = '#3a2e20' },
    DiffDelete = { fg = p.red_text, bg = '#3a241e' },
    DiffText = { bg = '#54422a' },
    GitSignsAdd = { fg = p.lamp },
    GitSignsChange = { fg = p.brass_light },
    GitSignsDelete = { fg = p.red_text },

    -- blink.cmp
    BlinkCmpMenu = { link = 'Pmenu' },
    BlinkCmpMenuBorder = { link = 'FloatBorder' },
    BlinkCmpMenuSelection = { link = 'PmenuSel' },
    BlinkCmpDoc = { link = 'NormalFloat' },
    BlinkCmpDocBorder = { link = 'FloatBorder' },
    BlinkCmpSignatureHelpBorder = { link = 'FloatBorder' },
    BlinkCmpLabelMatch = { fg = p.red_text, bold = true },
    BlinkCmpLabelDeprecated = { fg = p.line_nr, strikethrough = true },
    BlinkCmpKind = { fg = p.brass },
    BlinkCmpSource = { fg = p.line_nr },
    BlinkCmpGhostText = { fg = p.line_nr },

    -- which-key
    WhichKey = { fg = p.brass_light, bold = true },
    WhichKeyGroup = { fg = p.violet_ink },
    WhichKeyDesc = { fg = p.manila },
    WhichKeySeparator = { fg = p.line_nr },
    WhichKeyNormal = { link = 'NormalFloat' },
    WhichKeyBorder = { link = 'FloatBorder' },
    WhichKeyTitle = { link = 'FloatTitle' },

    -- snacks: picker, explorer, dashboard, notifier, indent
    SnacksPicker = { link = 'NormalFloat' },
    SnacksPickerBorder = { link = 'FloatBorder' },
    SnacksPickerTitle = { link = 'FloatTitle' },
    SnacksPickerMatch = { fg = p.red_text, bold = true },
    SnacksPickerPrompt = { fg = p.brass },
    SnacksPickerCursorLine = { bg = p.oak_visual },
    SnacksPickerListCursorLine = { bg = p.oak_visual },
    SnacksPickerSelected = { fg = p.violet_ink },
    SnacksPickerDir = { fg = p.ink_dim },
    SnacksPickerFile = { fg = p.manila },
    SnacksPickerTotals = { fg = p.line_nr },
    SnacksPickerGitStatusAdded = { fg = p.lamp },
    SnacksPickerGitStatusModified = { fg = p.brass_light },
    SnacksPickerGitStatusUntracked = { fg = p.violet_ink },
    SnacksPickerGitStatusDeleted = { fg = p.red_text },
    SnacksPickerPathHidden = { fg = p.line_nr },
    SnacksPickerPathIgnored = { fg = p.oak_track },
    SnacksPickerTree = { fg = p.oak_track },
    SnacksExplorerNormal = { fg = p.manila, bg = p.oak_shelf },
    SnacksDashboardHeader = { fg = p.brass },
    SnacksDashboardTitle = { fg = p.manila_pulled, bold = true },
    SnacksDashboardDesc = { fg = p.manila },
    SnacksDashboardKey = { fg = p.red_text, bold = true },
    SnacksDashboardIcon = { fg = p.brass },
    SnacksDashboardFile = { fg = p.manila },
    SnacksDashboardDir = { fg = p.line_nr },
    SnacksDashboardFooter = { fg = p.ink_dim },
    SnacksDashboardSpecial = { fg = p.violet_ink },
    SnacksIndent = { fg = '#3a2e25' },
    SnacksIndentScope = { fg = p.brass },
    SnacksInputNormal = { link = 'NormalFloat' },
    SnacksInputBorder = { link = 'FloatBorder' },
    SnacksInputTitle = { link = 'FloatTitle' },
    SnacksNotifierError = { fg = p.manila },
    SnacksNotifierBorderError = { fg = p.red_text },
    SnacksNotifierTitleError = { fg = p.red_text, bold = true },
    SnacksNotifierIconError = { fg = p.red_text },
    SnacksNotifierWarn = { fg = p.manila },
    SnacksNotifierBorderWarn = { fg = p.brass_light },
    SnacksNotifierTitleWarn = { fg = p.brass_light, bold = true },
    SnacksNotifierIconWarn = { fg = p.brass_light },
    SnacksNotifierInfo = { fg = p.manila },
    SnacksNotifierBorderInfo = { fg = p.brass },
    SnacksNotifierTitleInfo = { fg = p.brass, bold = true },
    SnacksNotifierIconInfo = { fg = p.brass },

    -- dropbar breadcrumbs
    DropBarIconUISeparator = { fg = p.oak_track },
    DropBarMenuCurrentContext = { bg = p.oak_visual },
    DropBarMenuHoverEntry = { bg = p.oak_visual },

    -- misc plugins
    FidgetTitle = { fg = p.brass, bold = true },
    FidgetTask = { fg = p.ink_dim },
    TodoBgTODO = { link = 'Todo' },
    HarpoonBorder = { link = 'FloatBorder' },
    HarpoonWindow = { link = 'NormalFloat' },
    LazyNormal = { link = 'NormalFloat' },
    LazyButtonActive = { link = 'PmenuSel' },
    MasonNormal = { link = 'NormalFloat' },
    MasonHeader = { link = 'FloatTitle' },
    MasonHighlight = { fg = p.brass_light },
    MasonHighlightBlockBold = { link = 'PmenuSel' },
  }
end

function M.load()
  vim.cmd 'highlight clear'
  if vim.g.syntax_on then
    vim.cmd 'syntax reset'
  end
  vim.o.background = 'dark'
  vim.o.termguicolors = true
  vim.g.colors_name = 'catalogue'

  local p = M.palette
  for group, spec in pairs(M.highlights(p)) do
    vim.api.nvim_set_hl(0, group, spec)
  end

  -- :terminal and lazygit use the same 16 inks as Ghostty
  local term = {
    p.oak, p.red_text, p.lamp, p.brass_light, p.violet_ink, p.copper, p.lamp, p.manila_filed,
    p.oak_track, p.red_text, p.lamp, p.brass_light, p.violet_ink, p.copper, p.lamp, p.manila_pulled,
  }
  for i, color in ipairs(term) do
    vim.g['terminal_color_' .. (i - 1)] = color
  end
end

return M
