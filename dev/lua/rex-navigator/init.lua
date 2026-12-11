local M = {}

---@enum (key) Direction
local dirs = {
  left = "h",
  down = "j",
  up = "k",
  right = "l",
}

---@param d Direction
local function navigate(d)
  return function()
    local win = vim.api.nvim_get_current_win()
    vim.cmd.wincmd(dirs[d])
    if vim.api.nvim_get_current_win() == win and vim.env.REX_BLOCK then
      vim.system({ "rex", "focus", d }, { timeout = 500 })
    end
  end
end

function M.setup()
  for d, k in pairs(dirs) do
    local lhs = string.format("<C-%s>", k)
    vim.keymap.set("n", lhs, navigate(d))
  end
end

return M
