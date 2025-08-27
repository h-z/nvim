return {
	"stevearc/conform.nvim",
	event = { "BufReadPre", "BufNewFile" },
	config = function()
		require("conform").setup({
			formatters_by_ft = {
				javascriptreact = { "prettier" },
				typescriptreact = { "prettier" },
				svelte = { "prettier" },
				css = { "prettier" },
				html = { "prettier" },
				json = { "prettier" },
				yaml = { "prettier" },
				markdown = { "prettier" },
				graphql = { "prettier" },
				liquid = { "prettier" },
				ruby = { "rubocop" },
				javascript = { "prettier" },
				typescript = { "prettier" },
				lua = { "stylua" },
				-- python = { "ruff" },
				python = {
					"ruff_fix",
					"ruff_format",
					"ruff_organize_imports",
				},
				-- python = { "ruff_format", "black" },
			},
			format_on_save = {
				lsp_fallback = true,
				async = false,
				timeout_ms = 1000,
			},
			formatters = {
				-- ruff_format = {
				-- 	command = function()
				-- 		return require("utils.python").get_python_path(vim.fn.getcwd()):gsub("python$", "ruff")
				-- 	end,
				-- },
				-- black = {
				-- 	command = function()
				-- 		return require("utils.python").get_python_path(vim.fn.getcwd()):gsub("python$", "black")
				-- 	end,
				-- },
				ruff = {
					command = "docker",
					args = { "compose", "run", "ruff_check" },
				},
			},
		})

		vim.keymap.set({ "n", "v" }, "<leader>mp", function()
			require("conform").format({
				lsp_fallback = true,
				async = false,
				timeout_ms = 1000,
			})
		end, { desc = "Format file or range (in visual mode)" })
	end,
}
