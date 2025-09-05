return {
	"nvim-treesitter/nvim-treesitter-context",
	config = function()
		require("treesitter-context").setup({
			enable = true, -- enable this plugin
			multiwindow = true,
			max_lines = 5, -- how many lines to show in the context window
			trim_scope = "inner", -- which context lines to discard if too long
			mode = "cursor", -- "cursor" or "topline"
			separator = "─", -- single line separator between context and code
			zindex = 20, -- priority on UI stack
		})
	end,
}
