return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	build = ":TSUpdate",
	config = function()
		local ts = require("nvim-treesitter")
		ts.setup({})
		ts.install({
			"c",
			"cpp",
			"lua",
			"vim",
			"vimdoc",
			"elixir",
			"javascript",
			"html",
			"python",
			"typescript",
			"markdown",
			"markdown_inline",
		})
		vim.api.nvim_create_autocmd("FileType", {
			group = vim.api.nvim_create_augroup("user_treesitter_indent", { clear = true }),
			pattern = { "c", "cpp", "lua", "elixir", "javascript", "html", "python", "typescript" },
			callback = function()
				vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
			end,
		})
	end,
}
