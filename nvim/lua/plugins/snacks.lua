-- nvim/lua/plugins/snacks.lua

local function set_rainbow()
  vim.api.nvim_set_hl(0, "RainbowRed",    { fg = "#E06C75" })
  vim.api.nvim_set_hl(0, "RainbowYellow", { fg = "#E5C07B" })
  vim.api.nvim_set_hl(0, "RainbowBlue",   { fg = "#61AFEF" })
  vim.api.nvim_set_hl(0, "RainbowOrange", { fg = "#D19A66" })
  vim.api.nvim_set_hl(0, "RainbowGreen",  { fg = "#98C379" })
  vim.api.nvim_set_hl(0, "RainbowViolet", { fg = "#C678DD" })
  vim.api.nvim_set_hl(0, "RainbowCyan",   { fg = "#56B6C2" })
end


return {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,
  init = function()
    set_rainbow()
    -- Le thème efface les couleurs custom : on les remet après chargement
    vim.api.nvim_create_autocmd("ColorScheme", { callback = set_rainbow })
  end,
  opts = {
    picker = { enabled = true },
    explorer = { enabled = true},
    terminal = { enabled = true},
    scratch  = { enabled = true},
    notifier = {
      enabled = true,
      timeout = 3000,                   -- durée d'affichage en ms (3 secondes)
      level = vim.log.levels.WARN,      -- seuil : WARN et ERROR seulement
      style = "compact",                -- petit format, peu envahissant
    },
    zen = { enabled = true, toggles = { dim = false }, win = { width = 120 } },
    indent = {
      enabled = true,
      animate = { enabled = false }, -- pas d'animation, tu n'aimes pas le fluide
      indent = {
        char = "┆",
        hl = {
          "RainbowRed", "RainbowYellow", "RainbowBlue", "RainbowOrange", "RainbowGreen", "RainbowViolet", "RainbowCyan" },
      },
      scope = { enabled = true },
    },
    dashboard = {
      enabled = true,
      width = 60,
      pane_gap = 4,
      preset = {
            header =[[
                                                                                   
                     ████ ██████           █████      ██                     
                    ███████████             █████                             
                    █████████ ███████████████████ ███   ███████████   
                   █████████  ███    █████████████ █████ ██████████████   
                  █████████ ██████████ █████████ █████ █████ ████ █████   
                ███████████ ███    ███ █████████ █████ █████ ████ █████  
               ██████  █████████████████████ ████ █████ █████ ████ ██████ 
      ]],
      },
      sections = {
        { section = "header" },
        { section = "keys", gap = 1, padding = 1 },

        -- Espaceur : pousse la colonne de droite au niveau de "Find File"
        { pane = 2, text = " ", padding = 11 },

        { pane = 2, icon = " ", title = "Recent Files", section = "recent_files", indent = 2, padding = 1 },
        { pane = 2, icon = " ", title = "Projects", section = "projects", indent = 2, padding = 1 },
        {
        pane = 2,
        icon = " ",
        title = "Git Status",
        section = "terminal",
        enabled = function() return Snacks.git.get_root() ~= nil end,
        cmd = "git status --short --branch --renames",
        height = 5,
        padding = 1,
        ttl = 5 * 60,
        indent = 3,
        },

        { section = "startup" },
        },
    },

  },
  keys = {
    { "<C-n>",      function() Snacks.explorer() end,   desc = "Explorateur" },
    { "<C-p>",      function() Snacks.picker.files() end,   desc = "Fichiers" },
    { "<leader>fg", function() Snacks.picker.grep() end,    desc = "Recherche dans le contenu" },
    { "<leader>fb", function() Snacks.picker.buffers() end, desc = "Buffers" },
    { "<leader>fo", function() Snacks.picker.recent() end,  desc = "Fichiers récents"},
    { "<leader>fh", function() Snacks.picker.help() end,    desc = "Aide" },
    { "<leader>en", function() Snacks.picker.files({ cwd = vim.fn.stdpath("config") }) end, desc = "Config nvim" },
    { "<leader>z", function() Snacks.zen() end, desc = "Mode zen" },
    { "<leader>.", function() Snacks.scratch() end, desc = "Bloc-notes" },
    { "<leader>un", function() Snacks.notifier.hide() end,         desc = "Fermer les notifications" },
    { "<leader>nh", function() Snacks.notifier.show_history() end, desc = "Historique des notifications" },
  },
}
