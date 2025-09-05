return {
	"nvim-treesitter/nvim-treesitter",
	build = ":TSUpdate",
	config = function()
		local config = require("nvim-treesitter.configs")

		config.setup({
			ensure_installed = {
				"ruby",
				"lua",
				"typescript",
				"javascript",
				"json",
				"html",
				"css",
				"scss",
				"yaml",
				"tsx",
				"graphql",
				"bash",
				"vim",
				"python",
				"requirements",
				"rust",
				"go",
				"java",
				"c",
				"cpp",
				"haskell",
				"php",
				"dockerfile",
				"svelte",
				"vue",
				"regex",
				"comment",
			},
			highlight = { enable = true },
			indent = { enable = true },
		})
	end,
}
