-- fixture for UI tests: known content, no diagnostics (keeps both configs stable)
local M = {}

function M.hello(name)
  -- TODO: greet louder
  print("hello " .. name)
  return name
end

return M
