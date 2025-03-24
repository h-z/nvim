return {
	"nvim-neo-tree/neo-tree.nvim",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"nvim-tree/nvim-web-devicons",
		"MunifTanjim/nui.nvim",
	},
	config = function()
		require("neo-tree").setup({
			filesystem = {
				filtered_items = {
					visible = true,
					show_hidden_count = true,
					hide_dotfiles = false,
					hide_gitignored = false,
				},
				follow_current_file = {
					enabled = true,
					leave_dirs_open = false,
				},
			},
		})

		vim.keymap.set("n", "\\", ":Neotree toggle left<CR>", { silent = true })
		vim.keymap.set("n", "|", ":Neotree show action=focus left reveal_force_cwd<CR>", { silent = true })
	end,
}
