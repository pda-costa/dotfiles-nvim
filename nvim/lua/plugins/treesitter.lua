-- return{
--   'nvim-treesitter/nvim-treesitter',
--   config = function()
--     local config = require("nvim-treesitter.config")
--     config.setup({
--       ensure_installed = {
--         "lua",
--         "javascript",
--         "vim",
--         "bash",
--         "python",
--         "json",
--         "yaml",
--         "markdown",
--         "markdown_inline"
--       },
--       highlight = {enable = true},
--       indent = {enable = true}
--     })
--   end
-- }
return {
  "nvim-treesitter/nvim-treesitter",
  enabled = false,
}
