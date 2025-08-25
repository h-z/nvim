return {
  "williamboman/mason.nvim",
  build = ":MasonUpdate", -- keep registry updated
  config = function()
    require("mason").setup()
  end,
}
