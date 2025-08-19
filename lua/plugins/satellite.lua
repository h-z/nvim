-- satellite.nvim is a Neovim plugin that displays decorated scrollbars.
return {
	"lewis6991/satellite.nvim",
	config = function()
		require("satellite").setup({})
	end,
}
