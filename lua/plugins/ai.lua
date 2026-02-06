-- ~/.config/nvim/lua/plugins/codeium.lua
return {
  {
    "Exafunction/codeium.nvim",
    event = "InsertEnter", -- load when entering insert mode
    config = function()
      local ok, codeium = pcall(require, "codeium")
      if not ok then
        vim.notify("Codeium failed to load", vim.log.levels.ERROR)
        return
      end

      codeium.setup({
        enable_cmp_source = true, -- if using nvim-cmp
        panel = {
          enabled = true,
        },
        suggestion = {
          enabled = true,
        },
      })
    end,
  },
}
