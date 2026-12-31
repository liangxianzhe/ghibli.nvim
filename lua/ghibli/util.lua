local M = {}

local function hex_to_rgb(hex)
  hex = hex:lower()
  return tonumber(hex:sub(2, 3), 16), tonumber(hex:sub(4, 5), 16), tonumber(hex:sub(6, 7), 16)
end

-- Blend first and second color.
-- mix is between 0 (first color) and 1 (second color).
function M.blend(first, second, mix)
  local r1, g1, b1 = hex_to_rgb(first)
  local r2, g2, b2 = hex_to_rgb(second)

  local function channel(a, b)
    local ret = (1 - mix) * a + mix * b
    return math.floor(math.min(math.max(0, ret), 255) + 0.5)
  end

  return string.format("#%02x%02x%02x", channel(r1, r2), channel(g1, g2), channel(b1, b2))
end

function M.is_light(hex)
  local r, g, b = hex_to_rgb(hex)
  return (0.299 * r + 0.587 * g + 0.114 * b) > 128
end

return M
