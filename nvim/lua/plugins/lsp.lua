return {
  "neovim/nvim-lspconfig",
  dependencies = {
    { "mason-org/mason.nvim", config = true },
    { "mason-org/mason-lspconfig.nvim", config = true },
  },
  config = function()
    require("mason").setup()
    require("mason-lspconfig").setup({
      ensure_installed = { "lua_ls", "pyright", "ts_ls" },
      automatic_installation = true,
    })

    local lspconfig = require("lspconfig")
    local servers = { "lua_ls", "pyright", "ts_ls" }

    for _, server in ipairs(servers) do
      lspconfig[server].setup({})
    end
  end,
}

