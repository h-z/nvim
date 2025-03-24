-- Deep buffer integration for Git
return {
  "lewis6991/gitsigns.nvim",
  config = function()
    require("gitsigns").setup({
      signcolumn = true,
      numhl = true,
      current_line_blame = true,
    })
  end,
}
