return {
	"mfussenegger/nvim-lint",
	event = { "BufReadPre", "BufNewFile" },
	config = function()
		local lint = require("lint")
		local python_util = require("utils.python")

		lint.linters_by_ft = {
			-- Python
			python = { "ruff" }, -- Ruff diagnostics
			-- Ruby
			ruby = { "rubocop" },
			-- JS/TS
			javascript = { "eslint_d" },
			typescript = { "eslint_d" },
			javascriptreact = { "eslint_d" },
			typescriptreact = { "eslint_d" },
			-- Lua
			lua = { "luacheck" },
		}

		lint.linters.ruff.cmd = python_util.get_python_path(vim.fn.getcwd()):gsub("python$", "ruff")

		-- Run linting on save and insert leave
		vim.api.nvim_create_autocmd({ "BufWritePost", "InsertLeave" }, {
			callback = function()
				require("lint").try_lint()
			end,
		})
	end,
}
