return {
	"nvim-telescope/telescope.nvim",
	dependencies = { "nvim-lua/plenary.nvim" },
	config = function()
		local action_state = require("telescope.actions.state")
		local telescope_state = require("telescope.state")

		local function scroll_preview_lines(prompt_bufnr, lines)
			local picker = action_state.get_current_picker(prompt_bufnr)
			local status = telescope_state.get_status(prompt_bufnr)
			local previewer = picker and picker.previewer

			if type(previewer) ~= "table" or previewer.scroll_fn == nil or status.preview_win == nil then
				return
			end

			previewer:scroll_fn(lines)
		end

		local mappings = {
			["<C-Up>"] = function(prompt_bufnr)
				scroll_preview_lines(prompt_bufnr, -5)
			end,
			["<C-Down>"] = function(prompt_bufnr)
				scroll_preview_lines(prompt_bufnr, 5)
			end,
		}

		require("telescope").setup({
			defaults = {
				mappings = {
					i = mappings,
					n = mappings,
				},
			},
		})
	end,
}

-- return {
-- 	"nvim-telescope/telescope.nvim",
-- 	dependencies = { "nvim-lua/plenary.nvim" },
-- 	config = function()
-- 		local telescope = require("telescope")
-- 		local actions = require("telescope.actions")
--
-- 		telescope.setup({
-- 			defaults = {
-- 				mappings = {
-- 					i = {
-- 						["<C-Down>"] = function(prompt_bufnr)
-- 							return actions.preview_scrolling_down(prompt_bufnr, { count = 5 })
-- 						end,
-- 						["<C-Up>"] = function(prompt_bufnr)
-- 							return actions.preview_scrolling_up(prompt_bufnr, { count = 5 })
-- 						end,
-- 					},
-- 					n = {
-- 						["<C-Down>"] = function(prompt_bufnr)
-- 							return actions.preview_scrolling_down(prompt_bufnr, { count = 5 })
-- 						end,
-- 						["<C-Up>"] = function(prompt_bufnr)
-- 							return actions.preview_scrolling_up(prompt_bufnr, { count = 5 })
-- 						end,
-- 					},
-- 				},
-- 			},
-- 		})
--
-- 		-- local builtin = require('telescope.builtin')
-- 		-- vim.keymap.set('n', '<leader>ff', builtin.find_files, {})
-- 		-- vim.keymap.set('n', '<leader>fg', builtin.git_files, {})
-- 		-- vim.keymap.set('n', '<leader>fl', builtin.live_grep, {})
-- 		-- vim.keymap.set('n', ';', builtin.buffers, {})
-- 		-- vim.keymap.set('n', '<leader>fh', builtin.help_tags, {})
-- 	end,
-- }
