return {
	"rmagatti/goto-preview",
	event = "BufEnter",
	config = true,
	keys = {
		{ "<leader>gp", ":lua require('goto-preview').goto_preview_definition()<cr>", desc = "Preview definition" },
	},
}
