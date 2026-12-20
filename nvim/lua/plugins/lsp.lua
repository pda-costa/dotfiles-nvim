-- nvim/lua/plugins/lsp.lua
return {
  "neovim/nvim-lspconfig",
  config = function()
    -- nom du serveur (lspconfig) = binaire à trouver dans le PATH
    local servers = {
      pyright = "pyright-langserver",
      ruff    = "ruff",
      bashls  = "bash-language-server",
      lua_ls  = "lua-language-server",
      clangd  = "clangd",
    }

    for name, bin in pairs(servers) do
      if vim.fn.executable(bin) == 1 then
        vim.lsp.enable(name)
      end
    end

    -- Raccourcis posés seulement quand un serveur s'attache au buffer
    vim.api.nvim_create_autocmd("LspAttach", {
      callback = function(args)
        local o = { buffer = args.buf }
        vim.keymap.set("n", "K", vim.lsp.buf.hover, o)
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, o)
        vim.keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, o)
      end,
    })
  end,
}
