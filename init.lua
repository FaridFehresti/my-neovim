-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")
local Terminal = require("toggleterm.terminal").Terminal

local lazygit = Terminal:new({
  cmd = "lazygit",
  direction = "float",
  hidden = true,
})

vim.keymap.set("n", "<leader>gg", function()
  lazygit:toggle()
end, { desc = "LazyGit" })
