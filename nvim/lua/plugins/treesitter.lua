-- nvim/lua/plugins/treesitter.lua
return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false,
  build = ":TSUpdate",
  config = function()
    require("nvim-treesitter").install(
      {
        "bash",
        "python",
        "lua",
        "vim",
        "vimdoc",
        "json",
        "yaml",
        "markdown",
        "markdown_inline",
        "c",
        "cpp",
      }
    )

    vim.api.nvim_create_autocmd("FileType", {
      pattern = {
        "sh",
        "bash",
        "python",
        "lua",
        "json",
        "yaml",
        "markdown",
        "c",
        "cpp",
      },
      callback = function()
        pcall(vim.treesitter.start)
      end,
    })
  end,
}
