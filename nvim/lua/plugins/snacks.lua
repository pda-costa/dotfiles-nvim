-- nvim/lua/plugins/snacks.lua
return {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,
  opts = {
    picker = { enabled = true },
    explorer = { enabled = true},
  },
  keys = {
    { "<C-n>",      function() Snacks.explorer() end,   desc = "Explorateur" },
    { "<C-p>",      function() Snacks.picker.files() end,   desc = "Fichiers" },
    { "<leader>fg", function() Snacks.picker.grep() end,    desc = "Recherche dans le contenu" },
    { "<leader>fb", function() Snacks.picker.buffers() end, desc = "Buffers" },
    { "<leader>fo", function() Snacks.picker.recent() end,  desc = "Fichiers récents" },
    { "<leader>fh", function() Snacks.picker.help() end,    desc = "Aide" },
    { "<leader>en", function() Snacks.picker.files({ cwd = vim.fn.stdpath("config") }) end, desc = "Config nvim" },
  },
}
