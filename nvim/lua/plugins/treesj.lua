-- nvim/lua/plugins/treesj.lua
return {
  'Wansmer/treesj',
  keys = { '<space>m', '<space>j', '<space>s' },
  dependencies = { 'nvim-treesitter/nvim-treesitter' }, -- if you install parsers with `nvim-treesitter`
  opts = {
    max_join_length = 1000, -- augmente selon ton besoin
  },
  config = function(_, opts)
    require('treesj').setup(opts)
  end,
}
