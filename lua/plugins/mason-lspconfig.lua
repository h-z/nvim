return {
  "williamboman/mason-lspconfig.nvim",
  dependencies = { "williamboman/mason.nvim" },
  config = function()
    require("mason-lspconfig").setup({
      ensure_installed = {
        "pyright",
        "eslint",
        "emmet_ls",
        "ruby_lsp",
        "graphql",
      },
      automatic_installation = true,
    })
  end,
}
