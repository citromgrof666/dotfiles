return {
	"lukas-reineke/indent-blankline.nvim",
	main = "ibl",
	---@module "ibl"
	---@type ibl.config
	opts = {},
	config = function()
		require("ibl").setup({
			scope = {
				enabled = true, -- Must be true to see the 'current' column
				show_start = false,
				show_end = false,
				highlight = { "IblScope" },
			},
			-- Optional: This makes the non-active lines very subtle
			indent = {
				char = "▏", -- or "│"
				highlight = { "IblIndent" },
			},
		})

		-- -- Optional: Make the background indent lines almost invisible
		-- vim.api.nvim_set_hl(0, "IblIndent", { fg = "#1f2335", nocombine = true })
		-- vim.api.nvim_set_hl(0, "IblScope", { fg = "#3b4261", nocombine = true }) THIS DOESNT DO SHIT!!!
	end,

	-- vim.api.nvim_set_hl(0, "IblScope", { link = "LineNr" })
	-- require("ibl").setup({
	-- 	scope = {
	-- 		-- enabled = true,
	-- 		-- show_start = true,
	-- 		enabled = false,
	-- 		show_start = false,
	-- 		show_end = false,
	-- 		highlight = { "IblScope" }, -- This tells it to use the group we defined above
	-- 	},
	-- })
	-- end,
}
