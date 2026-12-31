local theme = require("ghibli.theme")
local util = require("ghibli.util")

local M = {}

local defaults = {
  transparent = false,
  overrides = nil,
}

M.options = vim.deepcopy(defaults)

function M.setup(options)
  M.options = vim.tbl_deep_extend("force", {}, defaults, options or {})
end

-- Load a colorscheme from a palette table.
-- Called by files in colors/, or from your own colors/<name>.lua.
function M.load(colors, name)
  vim.o.background = util.is_light(colors.background) and "light" or "dark"
  vim.cmd("hi clear")

  vim.g.colors_name = name or vim.fn.expand("<sfile>:t:r")
  M.colors = colors

  local groups = theme.build(colors, M.options)
  if M.options.overrides then
    local extra = M.options.overrides(groups, colors)
    if extra then
      for group, hl in pairs(extra) do
        groups[group] = hl
      end
    end
  end

  for group, hl in pairs(groups) do
    vim.api.nvim_set_hl(0, group, hl)
  end

  theme.set_terminal(colors)
end

return M
