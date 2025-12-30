local ls = require 'luasnip'
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node
local f = ls.function_node
local c = ls.choice_node

local snippets = {
  -- if err != nil check (most common)
  s('iferr', {
    t 'if err != nil {',
    t { '', '\t' },
    i(1, 'return err'),
    t { '', '}' },
  }),

  -- if err != nil with custom return
  s('iferre', {
    t 'if err != nil {',
    t { '', '\treturn ' },
    i(1, 'nil'),
    t ', err',
    t { '', '}' },
  }),

  -- if nil check for a variable
  s('ifnil', {
    t 'if ',
    i(1, 'variable'),
    t ' == nil {',
    t { '', '\t' },
    i(2, 'return'),
    t { '', '}' },
  }),

  -- if not nil check
  s('ifnnil', {
    t 'if ',
    i(1, 'variable'),
    t ' != nil {',
    t { '', '\t' },
    i(2),
    t { '', '}' },
  }),

  -- error handling with wrap
  s('errw', {
    t 'if err != nil {',
    t { '', '\treturn fmt.Errorf("' },
    i(1, 'failed to do something'),
    t ': %w", err)',
    t { '', '}' },
  }),

  -- error handling with log and return
  s('errl', {
    t 'if err != nil {',
    t { '', '\tlog.Printf("' },
    i(1, 'error'),
    t ': %v", err)',
    t { '', '\treturn ' },
    i(2, 'err'),
    t { '', '}' },
  }),

  -- simple nil return pattern (for functions returning error)
  s('reterr', {
    t 'if err != nil {',
    t { '', '\treturn err' },
    t { '', '}' },
  }),

  -- nil check with panic
  s('ifnilp', {
    t 'if ',
    i(1, 'variable'),
    t ' == nil {',
    t { '', '\tpanic("' },
    i(2, 'unexpected nil'),
    t '")',
    t { '', '}' },
  }),
}

return snippets


