local M = {};

M.theme_color= function (key, fallback)
  local pipe = io.popen("omarchy-theme-color " .. key .. " 2>/dev/null")
  if not pipe then return fallback end
  local value = pipe:read("*l")
  pipe:close()
  if not value or value == "" then return fallback end
  return value
end
M.dump= function(value, indent, seen)
  indent = indent or 0
  seen = seen or {}

  if type(value) ~= "table" then
    if type(value) == "string" then
      return string.format("%q", value)
    end
    return tostring(value)
  end

  if seen[value] then
    return "<circular reference>"
  end

  if next(value) == nil then
    return "{}"
  end

  seen[value] = true
  local spacing = string.rep("  ", indent)
  local lines = { "{" }

  for k, v in pairs(value) do
    local keyStr = type(k) == "string" and k or ("[" .. tostring(k) .. "]")
    local valStr = M.dump(v, indent + 1, seen)
    table.insert(lines, spacing .. "  " .. keyStr .. " = " .. valStr .. ",")
  end

  table.insert(lines, spacing .. "}")
  seen[value] = nil

  return table.concat(lines, "\n")
end

M.pprint = function(...)
  for i = 1, select("#", ...) do
    local v = select(i, ...)
    print(M.dump(v))
  end
end

return M
