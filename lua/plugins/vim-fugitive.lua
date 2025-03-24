return {
  "tpope/vim-fugitive",
  dependencies = { "tpope/vim-rhubarb" },
  keys = {
    { "<leader>gbl", ":Git blame<cr>", desc = "Git blame" },
    { "<leader>gs", ":Git<cr>", desc = "Git status" },
    { "<leader>gbr", ":GBrowse<cr>", desc = "Git browse", mode = { "n", "v" } },
  },
}
