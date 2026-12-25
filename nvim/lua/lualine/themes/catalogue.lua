-- The mode is a slip on the drawer front: filed when reading, pulled while writing,
-- stamped violet for a selection, red for a replace.
local p = require('catalogue').palette

local function slip(fg, bg)
  return {
    a = { fg = fg, bg = bg, gui = 'bold' },
    b = { fg = p.manila, bg = p.oak_raised },
    c = { fg = p.ink_dim, bg = p.oak_shelf },
  }
end

return {
  normal = slip(p.ink, p.manila_filed),
  insert = slip(p.red, p.manila_pulled),
  visual = slip(p.manila_pulled, p.violet),
  replace = slip(p.manila_pulled, p.red),
  command = slip(p.ink, p.brass),
  terminal = slip(p.ink, p.lamp),
  inactive = {
    a = { fg = p.line_nr, bg = p.oak_shelf },
    b = { fg = p.line_nr, bg = p.oak_shelf },
    c = { fg = p.line_nr, bg = p.oak_shelf },
  },
}
