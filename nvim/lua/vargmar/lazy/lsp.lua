return {
	"neovim/nvim-lspconfig",
	dependencies = {
		"williamboman/mason.nvim",
		"williamboman/mason-lspconfig.nvim",
		"hrsh7th/cmp-nvim-lsp",
		"hrsh7th/nvim-cmp",
		"L3MON4D3/LuaSnip",
		"saadparwaiz1/cmp_luasnip",
		"j-hui/fidget.nvim",
	},
	config = function()
		local capabilities = require("cmp_nvim_lsp").default_capabilities()
		require("fidget").setup({})

		-- Global defaults for all enabled LSP servers
		vim.lsp.config("*", {
			capabilities = capabilities,
		})

		-- Lua
		vim.lsp.config("lua_ls", {
			settings = {
				Lua = {
					runtime = { version = "LuaJIT" },
					diagnostics = { globals = { "vim" } },
					workspace = {
						checkThirdParty = false,
						library = { vim.env.VIMRUNTIME },
					},
				},
			},
		})

		-- Python (Pyright)
		vim.lsp.config("pyright", {
			settings = {
				python = {
					analysis = {
						typeCheckingMode = "basic",
						autoSearchPaths = true,
						useLibraryCodeForTypes = true,
						diagnosticMode = "openFilesOnly",
					},
				},
			},
		})

		-- Python (Ruff)
		vim.lsp.config("ruff", {})

		-- Keep mason-lspconfig installed without auto-running legacy .setup() handlers
		require("mason-lspconfig").setup({
			automatic_enable = false,
		})

		-- Enable LSP servers
		vim.lsp.enable({
			"lua_ls",
			"bashls",
			"yamlls",
			"pyright",
			"ruff",
		})

		vim.o.updatetime = 600

		vim.api.nvim_create_autocmd("LspAttach", {
			group = vim.api.nvim_create_augroup("user_lsp_hover_diagnostics", { clear = true }),
			callback = function(event)
				vim.api.nvim_create_autocmd("CursorHold", {
					group = vim.api.nvim_create_augroup("user_hover_diagnostics_" .. event.buf, { clear = true }),
					buffer = event.buf,
					callback = function()
						vim.diagnostic.open_float(nil, {
							focus = false,
							scope = "cursor",
						})
					end,
				})
			end,
		})
	end,
}

-- require("mason").setup()
--
-- require("mason-lspconfig").setup({
-- 	handlers = {
-- 		function(server_name)
-- 			require("lspconfig")[server_name].setup({
-- 				capabilities = capabilities,
-- 			})
-- 		end,
-- 		-- Lua
-- 		["lua_ls"] = function()
-- 			require("lspconfig").lua_ls.setup({
-- 				capabilities = capabilities,
-- 				settings = {
-- 					Lua = {
-- 						runtime = { version = "LuaJIT" },
-- 						diagnostics = { globals = { "vim" } },
-- 						workspace = { checkThirdParty = false, library = { vim.env.VIMRUNTIME } },
-- 					},
-- 				},
-- 			})
-- 		end,
-- 		-- Python (Pyright: types, completions, navigation)
-- 		["pyright"] = function()
-- 			require("lspconfig").pyright.setup({
-- 				capabilities = capabilities,
-- 				settings = {
-- 					python = {
-- 						analysis = {
-- 							typeCheckingMode = "basic",
-- 							autoSearchPaths = true,
-- 							useLibraryCodeForTypes = true,
-- 						},
-- 					},
-- 				},
-- 			})
-- 		end,
-- 		-- Python (Ruff: fast linting and formatting)
-- 		["ruff"] = function()
-- 			require("lspconfig").ruff.setup({
-- 				capabilities = capabilities,
-- 			})
-- 		end,
-- 	},
-- })
-- -- -- MANUALLY setup JDTLS with a robust root_dir
-- -- -- We use the long-form setup to avoid the indexing bug
-- -- vim.lsp.config("jdtls", {
-- -- 	cmd = { "jdtls" },
-- -- 	capabilities = capabilities,
-- -- 	root_marker = { "pom.xml", "gradle.build", ".git" },
-- -- 	-- Use the current working directory as a fallback if no marker is found
-- -- 	root_dir = vim.fn.getcwd(),
-- -- 	settings = {
-- -- 		java = {
-- -- 			configuration = {
-- -- 				runtime = {
-- -- 					-- If jdtls fails to start, ensure this points to a JDK 17+ path
-- -- 				},
-- -- 			},
-- -- 		},
-- -- 	},
-- -- })
-- -- -- Enable the config for Java files
-- -- vim.api.nvim_create_autocmd("FileType", {
-- -- 	pattern = "java",
-- -- 	callback = function()
-- -- 		vim.lsp.enable("jdtls")
-- -- 	end,
-- -- })
-- 	end,
-- }
