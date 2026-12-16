-- Theme switching: remembers the last colorscheme and offers a picker.
local M = {}

local default = "kanagawa"
local file = vim.fn.stdpath("state") .. "/colorscheme"

local function saved()
  local f = io.open(file, "r")
  if not f then
    return default
  end
  local name = vim.trim(f:read("*a") or "")
  f:close()
  return name ~= "" and name or default
end

-- apply the saved theme; fall back to the default if it's gone
function M.load()
  if not pcall(vim.cmd.colorscheme, saved()) then
    vim.cmd.colorscheme(default)
  end
end

-- live-preview picker over the installed themes (Neovim's built-in ones left out)
function M.pick()
  require("telescope.builtin").colorscheme({
    enable_preview = true,
    ignore_builtins = true,
  })
end

-- remember every colorscheme change, whether from the picker or :colorscheme
vim.api.nvim_create_autocmd("ColorScheme", {
  callback = function(ev)
    local f = io.open(file, "w")
    if f then
      f:write(ev.match)
      f:close()
    end
  end,
})

vim.keymap.set("n", "<leader>th", M.pick, { desc = "Pick theme" })

return M
