-- BREAKPOINTS PERSISTANCE
local function save_breakpoints()
	local breakpoints = require("dap.breakpoints").get()
	local path = vim.fn.stdpath("data") .. "/dap-breakpoints.json"
	local data = {}

	for bufnr, bps in pairs(breakpoints) do
		local file = vim.api.nvim_buf_get_name(bufnr)
		if file ~= "" and #bps > 0 then
			data[file] = {}
			for _, bp in ipairs(bps) do
				table.insert(data[file], {
					line = bp.line,
					condition = bp.condition,
					hit_condition = bp.hitCondition,
					log_message = bp.logMessage,
				})
			end
		end
	end

	local file = io.open(path, "w")
	if file then
		file:write(vim.json.encode(data))
		file:close()
	end
end

local function load_breakpoints()
	local path = vim.fn.stdpath("data") .. "/dap-breakpoints.json"
	local file = io.open(path, "r")
	if not file then
		return
	end

	local content = file:read("*a")
	file:close()
	if not content or content == "" then
		return
	end

	local ok, data = pcall(vim.json.decode, content)
	if not ok or type(data) ~= "table" then
		return
	end

	local bps_api = require("dap.breakpoints")
	for file_path, bps in pairs(data) do
		local bufnr = vim.fn.bufadd(file_path)
		vim.fn.bufload(bufnr)
		for _, bp in ipairs(bps) do
			bps_api.set({
				condition = bp.condition,
				hit_condition = bp.hit_condition,
				log_message = bp.log_message,
			}, bufnr, bp.line)
		end
	end
end

return {
	"mfussenegger/nvim-dap",
	dependencies = {
		"rcarriga/nvim-dap-ui",
		"nvim-neotest/nvim-nio",
	},
	config = function()
		local dap = require("dap")
		local dapui = require("dapui")

		-- Custom breakpoint sign colors and icons
		vim.api.nvim_set_hl(0, "DapBreakpointRed", { fg = "#e5534b" })
		vim.api.nvim_set_hl(0, "DapBreakpointYellow", { fg = "#e2b93d" })
		vim.api.nvim_set_hl(0, "DapStoppedGreen", { fg = "#57ab5a", bg = "#233628" })

		vim.fn.sign_define("DapBreakpoint", {
			text = "●",
			texthl = "DapBreakpointRed",
			linehl = "",
			numhl = "DapBreakpointRed",
		})
		vim.fn.sign_define("DapBreakpointCondition", {
			text = "◆",
			texthl = "DapBreakpointYellow",
			linehl = "",
			numhl = "",
		})
		vim.fn.sign_define("DapLogPoint", {
			text = "◎",
			texthl = "DapBreakpointYellow",
			linehl = "",
			numhl = "",
		})
		vim.fn.sign_define("DapStopped", {
			text = "▶",
			texthl = "DapStoppedGreen",
			linehl = "DapStoppedGreen",
			numhl = "DapStoppedGreen",
		})

		dapui.setup({
			wrap = true,
			-- layouts = {
			-- 	{
			-- 		elements = {
			-- 			{ id = "scopes", size = 0.35 },
			-- 			{ id = "breakpoints", size = 0.15 },
			-- 			{ id = "stacks", size = 0.20 },
			-- 			{ id = "watches", size = 0.30 },
			-- 		},
			-- 		size = 55, -- widen left sidebar (default is 40)
			-- 		position = "left",
			-- 	},
			-- 	{
			-- 		elements = {
			-- 			{ id = "repl", size = 0.5 },
			-- 			{ id = "console", size = 0.5 },
			-- 		},
			-- 		size = 12,
			-- 		position = "bottom",
			-- 	},
			-- },
			render = {
				max_value_lines = 50, -- increase from default; set to nil for unlimited lines
			},
		})

		dap.listeners.after.event_initialized["dapui_config"] = function()
			dapui.open()
		end
		-- dap.listeners.before.event_terminated["dapui_config"] = function()
		-- 	dapui.close()
		-- end
		-- dap.listeners.before.event_exited["dapui_config"] = function()
		-- 	dapui.close()
		-- end
		--
		local group = vim.api.nvim_create_augroup("user_dap_persistence", { clear = true })

		vim.api.nvim_create_autocmd("User", {
			group = group,
			pattern = "PersistenceSavePre",
			callback = save_breakpoints,
		})

		vim.api.nvim_create_autocmd("User", {
			group = group,
			pattern = "PersistenceLoadPost",
			callback = load_breakpoints,
		})
	end,
}

-- return {
-- 	"mfussenegger/nvim-dap",
-- 	dependencies = {
-- 		"rcarriga/nvim-dap-ui",
-- 		"nvim-neotest/nvim-nio",
-- 	},
-- 	config = function()
-- 		local dap = require("dap")
-- 		local dapui = require("dapui")
--
-- 		-- Custom breakpoint sign colors and icons
-- 		vim.api.nvim_set_hl(0, "DapBreakpointRed", { fg = "#e5534b" })
-- 		vim.api.nvim_set_hl(0, "DapBreakpointYellow", { fg = "#e2b93d" })
-- 		vim.api.nvim_set_hl(0, "DapStoppedGreen", { fg = "#57ab5a", bg = "#233628" })
--
-- 		vim.fn.sign_define("DapBreakpoint", {
-- 			text = "●",
-- 			texthl = "DapBreakpointRed",
-- 			linehl = "",
-- 			numhl = "DapBreakpointRed",
-- 		})
-- 		vim.fn.sign_define("DapBreakpointCondition", {
-- 			text = "◆",
-- 			texthl = "DapBreakpointYellow",
-- 			linehl = "",
-- 			numhl = "",
-- 		})
-- 		vim.fn.sign_define("DapLogPoint", {
-- 			text = "◎",
-- 			texthl = "DapBreakpointYellow",
-- 			linehl = "",
-- 			numhl = "",
-- 		})
-- 		vim.fn.sign_define("DapStopped", {
-- 			text = "▶",
-- 			texthl = "DapStoppedGreen",
-- 			linehl = "DapStoppedGreen",
-- 			numhl = "DapStoppedGreen",
-- 		})
--
-- 		dapui.setup()
--
-- 		dap.listeners.after.event_initialized["dapui_config"] = function()
-- 			dapui.open()
-- 		end
-- 		dap.listeners.before.event_terminated["dapui_config"] = function()
-- 			dapui.close()
-- 		end
-- 		dap.listeners.before.event_exited["dapui_config"] = function()
-- 			dapui.close()
-- 		end
-- 	end,
-- }
