return {
	"nvim-tree/nvim-tree.lua",
	version = "*",
	lazy = false,
	dependencies = {
		"nvim-tree/nvim-web-devicons",
	},
	config = function()
		-- Define the attach function exactly as the docs suggest
		local function my_on_attach(bufnr)
			local api = require("nvim-tree.api")

			local function opts(desc)
				return { desc = "nvim-tree: " .. desc, buffer = bufnr, noremap = true, silent = true, nowait = true }
			end

			-- Use the official API path for default mappings
			api.config.mappings.default_on_attach(bufnr)

			-- Remove mappings
			vim.keymap.del("n", "<Tab>", { buffer = bufnr })

			-- Add your custom mappings
			vim.keymap.set("n", "+", api.tree.change_root_to_node, opts("Zoom In / CD"))
			vim.keymap.set("n", "<kPlus>", api.tree.change_root_to_node, opts("Zoom In / CD (Numpad)"))
			vim.keymap.set("n", "-", api.tree.change_root_to_parent, opts("Zoom Out / Up"))
			vim.keymap.set("n", "<kMinus>", api.tree.change_root_to_parent, opts("Zoom Out / Up (Numpad)"))
			vim.keymap.set("n", "?", api.tree.toggle_help, opts("Help"))
		end

		-- Pass the function into setup
		require("nvim-tree").setup({
			on_attach = my_on_attach, -- This is the reference to the function above
			update_focused_file = {
				enable = true,
				update_root = true,
			},
			sync_root_with_cwd = true,
			respect_buf_cwd = true,
			filters = {
				dotfiles = false,
				git_ignored = false,
			},
		})

		-- vim's pwd should point to project root - if it exists, otherwise, just regular pwd of the currently opened file
		local root_markers = { ".git", "pyproject.toml", "setup.py", "Cargo.toml", "package.json" }

		local function find_project_root(filepath)
			local start_dir = vim.fn.fnamemodify(filepath, ":p:h")
			local found = vim.fs.find(root_markers, {
				path = start_dir,
				upward = true,
			})[1]

			if found then
				return vim.fs.dirname(found)
			end

			return start_dir
		end

		vim.api.nvim_create_autocmd("BufEnter", {
			group = vim.api.nvim_create_augroup("user_smart_project_cwd", { clear = true }),
			callback = function(args)
				local buftype = vim.api.nvim_get_option_value("buftype", { buf = args.buf })
				local filepath = vim.api.nvim_buf_get_name(args.buf)

				if buftype == "" and filepath ~= "" then
					local target_dir = find_project_root(filepath)
					if vim.fn.isdirectory(target_dir) == 1 and vim.fn.getcwd() ~= target_dir then
						vim.cmd.cd(vim.fn.fnameescape(target_dir))
					end
				end
			end,
		})
	end,
}
