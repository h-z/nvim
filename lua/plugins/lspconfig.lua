return {
	"neovim/nvim-lspconfig",
	event = { "BufReadPre", "BufNewFile" },
	dependencies = {
		"hrsh7th/cmp-nvim-lsp",
		{ "antosha417/nvim-lsp-file-operations", config = true },
		{ "folke/neodev.nvim", opts = {} },
		"williamboman/mason.nvim",
		"williamboman/mason-lspconfig.nvim",
	},
	config = function()
		local cmp = require("cmp_nvim_lsp")
		local capabilities = cmp.default_capabilities()

		local on_attach = function(_, bufnr)
			local opts = { buffer = bufnr, silent = true }
			local km = vim.keymap
			km.set("n", "gd", "<cmd>Telescope lsp_definitions<CR>", opts)
			km.set("n", "gR", "<cmd>Telescope lsp_references<CR>", opts)
			km.set("n", "gi", "<cmd>Telescope lsp_implementations<CR>", opts)
			km.set("n", "K", vim.lsp.buf.hover, opts)
			km.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
			km.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, opts)
			km.set("n", "gF", vim.lsp.buf.format, opts)
			km.set("n", "<leader>d", vim.diagnostic.open_float, opts)
			km.set("n", "<C-k>", vim.diagnostic.open_float, opts)
			km.set("n", "<leader>D", "<cmd>Telescope diagnostics bufnr=0<CR>", opts)
			km.set("n", "[d", vim.diagnostic.goto_prev, opts)
			km.set("n", "]d", vim.diagnostic.goto_next, opts)
			km.set("n", "<leader>rs", ":LspRestart<CR>", opts)
		end

		vim.diagnostic.config({
			float = { source = "always" },
			signs = {
				text = {
					[vim.diagnostic.severity.ERROR] = " ",
					[vim.diagnostic.severity.WARN] = " ",
					[vim.diagnostic.severity.HINT] = "󰠠 ",
					[vim.diagnostic.severity.INFO] = " ",
				},
			},
			virtual_text = true,
			severity_sort = true,
		})

		-- Default settings via vim.lsp.config
		vim.lsp.config("*", {
			capabilities = capabilities,
			on_attach = on_attach,
		})

		-- Per-server overrides
		-- vim.lsp.config("ts_ls", {
		-- 	on_attach = on_attach,
		-- 	capabilities = capabilities,
		-- 	init_options = {
		-- 		plugins = { -- I think this was my breakthrough that made it work
		-- 			{
		-- 				name = "@vue/typescript-plugin",
		-- 				location = "/usr/local/lib/node_modules/@vue/language-server",
		-- 				languages = { "vue" },
		-- 			},
		-- 		},
		-- 	},
		-- 	filetypes = { "typescript", "javascript", "javascriptreact", "typescriptreact", "vue" },
		-- })

		vim.lsp.config("volar", {
			filetypes = { "vue", "typescript", "javascript", "json" },
			init_options = {
				vue = {
					version = 2, -- 👈 Vue 2 mode
				},
			},
		})

		-- vim.lsp.config("vuels", {
		-- 	filetypes = { "vue" },
		-- })

		-- vim.lsp.config("eslint", {
		-- 	capabilities = capabilities,
		-- 	on_attach = function(client, bufnr)
		-- 		client.server_capabilities.documentFormattingProvider = true
		-- 		local group = vim.api.nvim_create_augroup("eslint_lsp", { clear = true })
		-- 		vim.api.nvim_create_autocmd("BufWritePre", {
		-- 			buffer = bufnr,
		-- 			callback = function()
		-- 				vim.lsp.buf.format({ async = true })
		-- 			end,
		-- 			group = group,
		-- 		})
		-- 		on_attach(client, bufnr)
		-- 	end,
		-- })

		-- vim.lsp.config("emmet_ls", {
		-- 	capabilities = capabilities,
		-- 	on_attach = on_attach,
		-- 	filetypes = { "html", "typescriptreact", "javascriptreact", "css", "sass", "scss", "less", "svelte" },
		-- })

		vim.lsp.config("ruby_lsp", {
			capabilities = capabilities,
			on_attach = on_attach,
			cmd = { os.getenv("HOME") .. "/.rbenv/shims/ruby-lsp" },
			init_options = {
				rubyVersionManager = "rbenv",
				enabledFeatures = { hover = true, diagnostics = true, completion = true },
			},
			settings = {
				ruby = { useBundler = true, useLanguageServer = true },
			},
			-- NOTE: silence the unsupported callback errors for now.
			handlers = {
				["workspace/diagnostic/refresh"] = function(...) end,
				["textDocument/diagnostic"] = function(...) end,
			},
		})

		vim.lsp.config("graphql", {
			capabilities = capabilities,
			on_attach = on_attach,
			filetypes = { "graphql", "gql", "svelte", "typescriptreact", "javascriptreact" },
		})

		local python_util = require("utils.python")

		vim.lsp.config("pyright", {
			capabilities = capabilities,
			on_attach = on_attach,
			settings = {
				python = {
					venvPath = vim.fn.expand("~/.pyenv/versions"),
					pythonPath = python_util.get_python_path(vim.fn.getcwd()),
				},
			},
		})
	end,
}
