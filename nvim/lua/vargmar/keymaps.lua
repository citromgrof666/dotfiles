local wk = require("which-key")
local ts = require("telescope.builtin")

vim.o.timeoutlen = 200 -- needed for example for ctrl+w in terminal mode: ctrl+w deletes a word, but ctrl+w+<arrowkey> can be used to navitage between windows. if there's no arrow input for timeoutlen ms, then ctrl+w gets executed.

-- Shared helper to prompt user for a path and execute a callback
local function prompt_for_dir(callback)
	vim.ui.input({
		prompt = "dir: ",
		completion = "dir",
		default = vim.fn.getcwd() .. "/",
	}, function(input)
		if input and input ~= "" then
			callback(input)
		end
	end)
end

--[[
~~~~~~~~~~~
~~~ LSP ~~~
~~~~~~~~~~~
]]
wk.add({
	-- LSP Group
	{ "<leader>l", group = "LSP" },
	{ "<leader>lh", vim.lsp.buf.hover, desc = "Hover Documentation" },
	{ "<leader>la", vim.lsp.buf.code_action, desc = "Code Action" },
	{ "<leader>lR", vim.lsp.buf.rename, desc = "Rename Symbol" },
	-- { "<leader>lr", vim.lsp.buf.references, desc = "Show References" },
	{ "<leader>lr", ts.lsp_references, desc = "Search References" },
	{ "<leader>le", vim.diagnostic.open_float, desc = "Error/warning line diagnostics" },
	{ "<leader>ls", ts.diagnostics, desc = "Search Diagnostics" },
	-- { "<leader>ls", vim.lsp.buf.signature_help, desc = "Signature Help" },
	{ "<leader>lS", ts.lsp_document_symbols, desc = "Document Symbols" },
	-- { "<leader>ld", vim.lsp.buf.definition, desc = "Go to definition" },
	{ "<leader>ld", ts.lsp_definitions, desc = "Go to Definition" },
	{ "<leader>lD", vim.lsp.buf.declaration, desc = "Go to Declaration" },
	-- { "<leader>li", vim.lsp.buf.implementation, desc = "Go to Implementation" },
	{ "<leader>li", ts.lsp_implementations, desc = "Go to Implementation" },
	{
		"<leader>lf",
		function()
			require("conform").format({ async = true, lsp_format = "fallback" })
		end,
		desc = "Format Buffer",
	},
	{
		"<leader>lt",
		function()
			vim.g.disable_autoformat = not vim.g.disable_autoformat
			local status = vim.g.disable_autoformat and "Disabled" or "Enabled"
			vim.notify("Autoformat " .. status, vim.log.levels.INFO, { title = "Conform" })
		end,
		desc = "Toggle Autoformat",
	},

	-- Navigation (Non-leader)
	-- { "gd", vim.lsp.buf.definition, desc = "Go to Definition" },
	{ "gD", vim.lsp.buf.declaration, desc = "Go to Declaration" },
	{ "gd", ts.lsp_definitions, desc = "Go to Definition" },
	{ "gi", ts.lsp_implementations, desc = "Go to Implementation" },
	-- { "gi", vim.lsp.buf.implementation, desc = "Go to Implementation" },
	{ "gn", vim.diagnostic.goto_next, desc = "Next Diagnostic" },
	{ "gN", vim.diagnostic.goto_prev, desc = "Prev Diagnostic" },
})

--[[
~~~~~~~~~~~~~~~~~~~~~
~~~ DAP DEBUGGING ~~~
~~~~~~~~~~~~~~~~~~~~~
]]
local function dap_continue()
	if vim.bo.filetype == "" then
		vim.cmd("filetype detect")
	end
	require("dap").continue()
end

local function dap_step_over()
	require("dap").step_over()
end

local function dap_step_into()
	require("dap").step_into()
end

local function dap_step_out()
	require("dap").step_out()
end

wk.add({
	{ "<leader>d", group = "Debug" },
	{
		"<leader>db",
		function()
			require("dap").toggle_breakpoint()
		end,
		desc = "Toggle Breakpoint",
	},
	{
		"<leader>du",
		function()
			require("dapui").toggle()
		end,
		desc = "Toggle Debug UI",
	},
	{
		"<leader>dq",
		function()
			require("dap").terminate()
			require("dapui").close()
		end,
		desc = "Quit debugging",
	},

	{ "<F5>", dap_continue, desc = "Start / Continue" },
	{ "<leader>dc", dap_continue, desc = "Start / Continue" },
	{ "<F10>", dap_step_over, desc = "Step Over" },
	{ "<leader>do", dap_step_over, desc = "Step Over" },
	{ "<F11>", dap_step_into, desc = "Step Into" },
	{ "<leader>di", dap_step_into, desc = "Step Into" },
	{ "<F12>", dap_step_out, desc = "Step Out" },
	{ "<leader>dO", dap_step_out, desc = "Step Out" },
	{
		"<leader>dw",
		function()
			require("dapui").elements.watches.add(vim.fn.expand("<cword>"))
		end,
		desc = "Watch word under cursor",
	},
})

-- vim.api.nvim_create_autocmd("LspAttach", {
-- 	group = vim.api.nvim_create_augroup("user_lsp_attach_keymaps", { clear = true }),
-- 	callback = function(event)
-- 		wk.add({
-- 			-- LSP Group
-- 			{ "<leader>l", group = "LSP" },
-- 			{ "<leader>lh", vim.lsp.buf.hover, desc = "Hover Documentation", buffer = event.buf },
-- 			{ "<leader>la", vim.lsp.buf.code_action, desc = "Code Action", buffer = event.buf },
-- 			{ "<leader>lR", vim.lsp.buf.rename, desc = "Rename Symbol", buffer = event.buf },
-- 			-- { "<leader>lr", vim.lsp.buf.references, desc = "Show References", buffer = event.buf },
-- 			{ "<leader>lr", ts.lsp_references, desc = "Search References", buffer = event.buf },
-- 			{ "<leader>le", vim.diagnostic.open_float, desc = "Error/warning line diagnostics", buffer = event.buf },
-- 			{ "<leader>ls", ts.diagnostics, desc = "Search Diagnostics", buffer = event.buf },
-- 			-- { "<leader>ls", vim.lsp.buf.signature_help, desc = "Signature Help", buffer = event.buf },
-- 			{ "<leader>lS", ts.lsp_document_symbols, desc = "Document Symbols", buffer = event.buf },
-- 			-- { "<leader>ld", vim.lsp.buf.definition, desc = "Go to definition", buffer = event.buf },
-- 			{ "<leader>ld", ts.lsp_definitions, desc = "Go to Definition", buffer = event.buf },
-- 			{ "<leader>lD", vim.lsp.buf.declaration, desc = "Go to Declaration", buffer = event.buf },
-- 			-- { "<leader>li", vim.lsp.buf.implementation, desc = "Go to Implementation", buffer = event.buf },
-- 			{ "<leader>li", ts.lsp_implementations, desc = "Go to Implementation", buffer = event.buf },
-- 			{
-- 				"<leader>lf",
-- 				function()
-- 					require("conform").format({ async = true, lsp_format = "fallback" })
-- 				end,
-- 				desc = "Format Buffer",
-- 				buffer = event.buf,
-- 			},
-- 			{
-- 				"<leader>lt",
-- 				function()
-- 					vim.g.disable_autoformat = not vim.g.disable_autoformat
-- 					local status = vim.g.disable_autoformat and "Disabled" or "Enabled"
-- 					vim.notify("Autoformat " .. status, vim.log.levels.INFO, { title = "Conform" })
-- 				end,
-- 				desc = "Toggle Autoformat",
-- 				buffer = event.buf,
-- 			},
--
-- 			-- Navigation (Non-leader)
-- 			-- { "gd", vim.lsp.buf.definition, desc = "Go to Definition", buffer = event.buf },
-- 			{ "gD", vim.lsp.buf.declaration, desc = "Go to Declaration", buffer = event.buf },
-- 			{ "gd", ts.lsp_definitions, desc = "Go to Definition", buffer = event.buf },
-- 			{ "gi", ts.lsp_implementations, desc = "Go to Implementation", buffer = event.buf },
-- 			-- { "gi", vim.lsp.buf.implementation, desc = "Go to Implementation", buffer = event.buf },
-- 			{ "gn", vim.diagnostic.goto_next, desc = "Next Diagnostic", buffer = event.buf },
-- 			{ "gN", vim.diagnostic.goto_prev, desc = "Prev Diagnostic", buffer = event.buf },
-- 		})
-- 	end,
-- })

--[[
~~~~~~~~~~~~~~~~~
~~~ TELESCOPE ~~~
~~~~~~~~~~~~~~~~~
]]
wk.add({
	{ "<leader>f", group = "Telescope Find" },
	{ "<leader>ff", ts.find_files, desc = "Find files", mode = "n" },
	{ "<leader>fg", ts.live_grep, desc = "Live grep", mode = "n" },
	{ "<leader>fo", ts.oldfiles, desc = "Find old files", mode = "n" },
	{
		"<leader>fF",
		function()
			prompt_for_dir(function(path)
				ts.find_files({ search_dirs = { path } })
			end)
		end,
		desc = "Find files in dir...",
		mode = "n",
	},
	{
		"<leader>fG",
		function()
			prompt_for_dir(function(path)
				ts.live_grep({ search_dirs = { path } })
			end)
		end,
		desc = "Live grep in dir...",
		mode = "n",
	},
})

--[[
~~~~~~~~~~~~~~
~~~ NEOGIT ~~~
~~~~~~~~~~~~~~
]]
wk.add({
	{ "<leader>g", "<cmd>Neogit<cr>", desc = "Neogit UI", mode = "n" },
	{ "<leader>gg", "<cmd>Neogit<cr>", desc = "Neogit UI", mode = "n" },
	{ "<leader>gf", "<cmd>Neogit cwd=%:p:h<cr>", desc = "Neogit (Current File)", mode = "n" },
	{
		"<leader>gG",
		function()
			prompt_for_dir(function(path)
				vim.cmd("Neogit cwd=" .. path)
			end)
		end,
		desc = "Neogit (Custom Path)",
		mode = "n",
	},
})

--[[
~~~~~~~~~~~~~~~~
~~~ GITSIGNS ~~~
~~~~~~~~~~~~~~~~
]]

local gs = require("gitsigns")
wk.add({
	{ "<leader>G", group = "Git Hunks" },
	{
		"<leader>Gp",
		function()
			gs.preview_hunk()
		end,
		desc = "Preview Hunk",
	},
	{
		"<leader>Gs",
		function()
			gs.stage_hunk()
		end,
		desc = "Stage Hunk",
		mode = { "n", "v" },
	},
	{
		"<leader>Gr",
		function()
			gs.reset_hunk()
		end,
		desc = "Reset Hunk",
		mode = { "n", "v" },
	},
	{
		"<leader>Gu",
		function()
			gs.undo_stage_hunk()
		end,
		desc = "Undo Stage Hunk",
	},
	{
		"<leader>Gb",
		function()
			gs.blame_line({ full = true })
		end,
		desc = "Blame Line (Full)",
	},
	{
		"<leader>Gt",
		function()
			gs.toggle_current_line_blame()
		end,
		desc = "Toggle Inline Blame",
	},
	{
		"<leader>Gn",
		function()
			gs.next_hunk()
		end,
		desc = "Next Hunk",
	},
	{
		"<leader>GN",
		function()
			gs.prev_hunk()
		end,
		desc = "Prev Hunk",
	},
})

--[[
~~~~~~~~~~~~~~~~~
~~~ NVIM-TREE ~~~
~~~~~~~~~~~~~~~~~
]]
-- this is just to toggle the explorer, other nvim-tree commands (which can be accessed when it's open) can be set in nvim-tree.lua.
-- press g? while the explorer is open to see available nvim-tree commands.
wk.add({
	{
		"<leader>e",
		function()
			require("nvim-tree.api").tree.toggle({
				-- path = "<args>",
				find_file = true,
				update_root = true,
				focus = true,
			})
		end,
		desc = "Toggle Explorer",
		mode = "n",
	},
})

--[[
~~~~~~~~~~~~~~~~~~~~~~~
~~~ RENDER MARKDOWN ~~~
~~~~~~~~~~~~~~~~~~~~~~~
]]
wk.add({
	{ "<leader>m", group = "Markdown" },
	{ "<leader>mt", "<cmd>RenderMarkdown toggle<cr>", desc = "Markdown toggle" },
	{ "<leader>mm", "<cmd>RenderMarkdown toggle<cr>", desc = "Markdown toggle" },
	{ "<leader>m<Up>", "<cmd>RenderMarkdown expand<cr>", desc = "Markdown expand +" },
	{ "<leader>m+", "<cmd>RenderMarkdown expand<cr>", desc = "Markdown expand +" },
	{ "<leader>m<Down>", "<cmd>RenderMarkdown contract<cr>", desc = "Markdown contract -" },
	{ "<leader>m-", "<cmd>RenderMarkdown contract<cr>", desc = "Markdown contract -" },
})

--[[
~~~~~~~~~~~~~~~~
~~~ TERMINAL ~~~
~~~~~~~~~~~~~~~~
]]
wk.add({
	{
		"<leader>t",
		"<cmd>botright 10split | term<cr>i",
		desc = "Terminal (Bottom)",
		mode = "n",
	},
	{ "<Esc>", "<C-\\><C-n>", desc = "Exit Terminal Mode", mode = "t" },
	{ "<C-w><Left>", [[<C-\><C-n><C-w>h]], desc = "Window Left" },
	{ "<C-w><Down>", [[<C-\><C-n><C-w>j]], desc = "Window Down" },
	{ "<C-w><Up>", [[<C-\><C-n><C-w>k]], desc = "Window Up" },
	{ "<C-w><Right>", [[<C-\><C-n><C-w>l]], desc = "Window Right" },
})

-- This ensures Ctrl+w works inside the terminal
local function term_nav(key, target)
	vim.keymap.set("t", key, [[<C-\><C-n><C-w>]] .. target, { desc = "Window " .. target })
end

-- Map Ctrl+w + direction
term_nav("<C-w>h", "h")
term_nav("<C-w>j", "j")
term_nav("<C-w>k", "k")
term_nav("<C-w>l", "l")
-- Map Ctrl+w + arrows
term_nav("<C-w><Left>", "h")
term_nav("<C-w><Down>", "j")
term_nav("<C-w><Up>", "k")
term_nav("<C-w><Right>", "l")

--[[
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
~~~ WINDOW MANAGEMENT, MOVEMENT, NAVIGATION ~~~
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
]]
-- Normal and Visual mode (Standard movement)
wk.add({
	mode = { "n", "v" },
	{ "<C-Up>", "5k", desc = "Jump Up 5" },
	{ "<C-k>", "5k", desc = "Jump Up 5" },
	{ "<C-Down>", "5j", desc = "Jump Down 5" },
	{ "<C-j>", "5j", desc = "Jump Down 5" },
	{ "<C-Left>", "5h", desc = "Jump Left 5" },
	{ "<C-h>", "5h", desc = "Jump Left 5" },
	{ "<C-Right>", "5l", desc = "Jump Right 5" },
	{ "<C-l>", "5l", desc = "Jump Right 5" },
})
-- Terminal mode
vim.keymap.set("t", "<C-Left>", [[<Esc>b]], { desc = "Jump word back" })
vim.keymap.set("t", "<C-Right>", [[<Esc>f]], { desc = "Jump word forward" })

wk.add({
	{ "<leader>w", group = "Windows" },
	{ "<leader>w<Up>", "<cmd>resize +10<cr>", desc = "Height +10" },
	{ "<leader>w<Down>", "<cmd>resize -10<cr>", desc = "Height -10" },
	{ "<leader>w<Right>", "<cmd>vertical resize +10<cr>", desc = "Width +10" },
	{ "<leader>w<Left>", "<cmd>vertical resize -10<cr>", desc = "Width -10" },
	{ "<leader>wq", "<cmd>tabclose<cr>", desc = "Close tab" },
})
wk.add({
	{ "<leader>q", "<cmd>tabclose<cr>", desc = "Close tab" },
})

-- NVIM DIFF MODE NAVIGATION
-- remapping [c and ]c

wk.add({
	{
		"<leader>n",
		function()
			if vim.wo.diff then
				vim.cmd("normal! ]c") -- Jump to next diff change
			else
				vim.diagnostic.jump({ count = 1 })
			end
		end,
		desc = "Next change (Diff) / Next diagnostic",
	},
	{
		"<leader>N",
		function()
			if vim.wo.diff then
				vim.cmd("normal! [c") -- Jump to previous diff change
			else
				vim.diagnostic.jump({ count = -1 })
			end
		end,
		desc = "Prev change (Diff) / Prev diagnostic",
	},
})

-- Jump forward/backward
-- vim.keymap.set({'n', 'v', 's'}, '<C-o>', '<C-o>', { noremap = true, silent = true })
vim.keymap.set("n", "<C-p>", "<Tab>", { noremap = true, silent = true })
-- vim.keymap.set('v', '<C-o>', [[:<C-u>exe "normal! gv\<C-o>"<CR>]], { noremap = true, silent = true })
-- vim.keymap.set('v', '<C-p>', [[:<C-u>exe "normal! gv\<Tab>"<CR>]], { noremap = true, silent = true })
vim.keymap.set("n", "<Tab>", ":tabnext<CR>", { silent = true })
vim.keymap.set("n", "<S-Tab>", ":tabprevious<CR>", { silent = true })

wk.add({
	{ "<leader>ww", "<cmd>lua require('nvim-window').pick()<cr>", desc = "Jump to window (visual)" },
	{ "<leader>wN", "<cmd>lua require('nvim-window').pick()<cr>", desc = "Jump to window N" },
})

-- hidden mappings for <leader>w0 through <leader>w9 so that it doesn't spam my whichkey UI
-- by default, vim numbering goes from 1 to 9, i remap it here from 0 to 8
-- note: (9)8 goes to the LAST window, not the (9th)8th, but I doubt it's common to have more than 3-4 windows open at a time and for this to cause confusion
for i = 0, 8 do
	wk.add({
		{
			"<leader>w" .. i,
			i + 1 .. "<C-w>w", -- N<C-w>w - Jump to window N
			hidden = true,
		},
	})
end

--[[
~~~~~~~~~~~~~
~~~ FLASH ~~~
~~~~~~~~~~~~~
]]
wk.add({
	{
		"s",
		function()
			require("flash").jump()
		end,
		desc = "Flash Jump",
		mode = { "n", "x", "o" },
	},
	{
		"S",
		function()
			require("flash").treesitter()
		end,
		desc = "Flash Treesitter",
		mode = { "n", "x", "o" },
	},
	-- {
	-- 	"r",
	-- 	function()
	-- 		require("flash").remote()
	-- 	end,
	-- 	desc = "Remote Flash",
	-- 	mode = "o",
	-- },
})

--[[
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
~~~ TYPING, CODING KEYBINDINGS ~~~
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
]]
-- Commenting (Normal and Visual mode)
wk.add({
	{
		"<leader>/",
		-- We use a function to send the exact right keys for the mode
		function()
			local mode = vim.api.nvim_get_mode().mode
			if mode == "v" or mode == "V" then
				-- In visual mode, send 'gc' to comment the selection
				-- <ESC> is used to exit visual mode immediately after
				return "gc"
			else
				-- In normal mode, send 'gcc' to comment the line
				return "gcc"
			end
		end,
		expr = true, -- Tells Which-Key that the string returned by the function should be executed
		desc = "Comment Toggle",
		mode = { "n", "v" },
		remap = true,
	},
})

--[[
~~~~~~~~~~~~~~~~~~~~~~~~~~
~~~ SESSION MANAGEMENT ~~~
~~~~~~~~~~~~~~~~~~~~~~~~~~
]]

local function decode_session_name(stem)
	local decoded = stem:gsub("%%", "/")
	decoded = decoded:gsub("^/home/[^/]+", "~")
	return decoded
end

local function delete_session()
	local session_dir = vim.fn.stdpath("state") .. "/sessions/"
	if vim.fn.isdirectory(session_dir) == 0 then
		vim.notify("No sessions found", vim.log.levels.WARN)
		return
	end

	local items = {}
	for name, ftype in vim.fs.dir(session_dir) do
		if ftype == "file" and name:match("%.vim$") then
			table.insert(items, {
				label = decode_session_name(name:gsub("%.vim$", "")),
				path = vim.fs.joinpath(session_dir, name),
			})
		end
	end

	table.sort(items, function(a, b)
		return a.label < b.label
	end)

	if #items == 0 then
		vim.notify("No sessions found", vim.log.levels.WARN)
		return
	end

	local labels = vim.tbl_map(function(item)
		return item.label
	end, items)

	vim.ui.select(labels, { prompt = "Delete session:" }, function(choice, idx)
		if not choice or not idx then
			return
		end

		local target = items[idx]
		vim.ui.select({ "Yes", "No" }, { prompt = "Delete '" .. target.label .. "'?" }, function(confirm)
			if confirm == "Yes" then
				if vim.fn.delete(target.path) == 0 then
					vim.notify("Deleted session: " .. target.label, vim.log.levels.INFO)
				else
					vim.notify("Failed to delete session: " .. target.label, vim.log.levels.ERROR)
				end
			end
		end)
	end)
end

wk.add({
	{ "<leader>s", group = "Session" },
	-- {
	-- 	"<leader>sr",
	-- 	function()
	-- 		require("persistence").load()
	-- 	end,
	-- 	desc = "Restore Session (cwd)",
	-- },
	{
		"<leader>ss",
		function()
			require("persistence").select()
		end,
		desc = "Select Session",
	},
	{
		"<leader>sl",
		function()
			require("persistence").load({ last = true })
		end,
		desc = "Restore Last Session",
	},
	{
		"<leader>sq",
		function()
			require("persistence").stop()
		end,
		desc = "Don't Save Current Session",
	},
	{
		"<leader>sd",
		delete_session,
		desc = "Delete Session (choose)",
	},
})

--[[
~~~~~~~~~~~~~~~~~~
~~~ COMPLETION ~~~
~~~~~~~~~~~~~~~~~~
]]
local ok_cmp, cmp = pcall(require, "cmp")

if ok_cmp then
	vim.g.cmp_enabled = true

	local function toggle_completion()
		vim.g.cmp_enabled = not vim.g.cmp_enabled
		cmp.setup({
			enabled = function()
				return vim.g.cmp_enabled
			end,
		})
		if not vim.g.cmp_enabled and cmp.visible() then
			cmp.close()
		end
		vim.notify("Completion " .. (vim.g.cmp_enabled and "enabled" or "disabled"), vim.log.levels.INFO)
	end
	wk.add({
		{
			"<leader>c",
			toggle_completion,
			desc = "Toggle Completion",
		},
	})

	wk.add({
		mode = { "i", "s" },
		{
			"<M-Up>",
			function(fallback)
				if cmp.visible() then
					cmp.select_prev_item()
				else
					fallback()
				end
			end,
			desc = "Previous Completion Item",
		},
		{
			"<M-Down>",
			function(fallback)
				if cmp.visible() then
					cmp.select_next_item()
				else
					fallback()
				end
			end,
			desc = "Next Completion Item",
		},
		{
			"<C-Space>",
			function()
				if cmp.visible() then
					cmp.confirm({ select = true })
				else
					cmp.complete()
				end
			end,
			desc = "Accept Completion / Trigger",
		},
	})
end
