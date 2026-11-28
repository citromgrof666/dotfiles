return {
	"williamboman/mason.nvim",
	dependencies = {
		"WhoIsSethDaniel/mason-tool-installer.nvim",
	},
	config = function()
		require("mason").setup()

		require("mason-tool-installer").setup({
			ensure_installed = {
				-- LSP Servers
				"lua-language-server",
				"bash-language-server",
				"yaml-language-server",
				-- "jdtls",
				"pyright",
				"ruff",
				-- "pytest-language-server",
				-- Formatters
				"stylua",
				"shfmt",
				"prettierd",
				"clang-format",
				-- "google-java-format",
			},
		})
	end,
}
