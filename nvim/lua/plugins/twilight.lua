return {
  {
    "folke/twilight.nvim",
    -- config = function()
    --   local twilight = require("twilight")
    --   function ToggleTwilightWindow()
    --     local win = vim.api.nvim_get_current_win()

    --     if vim.w.twilight_active then
    --       twilight.disable()
    --       vim.w.twilight_active = false
    --     else
    --       twilight.enable()
    --       vim.w.twilight_active = true
    --     end
    --   end
    -- end,

    -- vim.keymap.set("n", "<leader>tw", ToggleTwilightWindow),
    opts = {
      dimming = {
        alpha = 0.25, -- intensité du sombre
        color = { "Normal", "#ffffff" },
        inactive = false,
      },
      context = 15, -- lignes visibles autour du curseur
      treesitter = true,
      expand = {
        "function",
        "method",
        "table",
        "if_statement",
      },
    },
    vim.keymap.set("n", "<leader>tw", "<cmd>Twilight<CR>"),
  }
}
