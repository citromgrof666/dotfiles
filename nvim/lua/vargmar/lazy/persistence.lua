return {
	"folke/persistence.nvim",
	lazy = false,
	opts = {
		dir = vim.fn.stdpath("state") .. "/sessions/", -- default session directory
		need = 1, -- minimum number of file buffers open to save a session
		branch = true, -- save separate sessions per Git branch
	},
	config = function(_, opts)
		local persistence = require("persistence")
		persistence.setup(opts)

		local max_sessions = 9
		local session_dir = opts.dir

		local function prune_old_sessions()
			if vim.fn.isdirectory(session_dir) == 0 then
				return
			end

			local files = {}
			for name, ftype in vim.fs.dir(session_dir) do
				if ftype == "file" and name:match("%.vim$") then
					local full_path = vim.fs.joinpath(session_dir, name)
					local stat = vim.uv.fs_stat(full_path)
					if stat and stat.mtime then
						table.insert(files, {
							path = full_path,
							mtime = stat.mtime.sec + (stat.mtime.nsec / 1e9),
						})
					end
				end
			end

			if #files <= max_sessions then
				return
			end

			-- Sort oldest first so the least recently used session is removed first
			table.sort(files, function(a, b)
				return a.mtime < b.mtime
			end)

			local to_remove = #files - max_sessions
			for i = 1, to_remove do
				vim.fn.delete(files[i].path)
			end
		end

		local group = vim.api.nvim_create_augroup("user_persistence_limit", { clear = true })

		vim.api.nvim_create_autocmd("VimEnter", {
			group = group,
			nested = true,
			callback = function()
				if vim.fn.argc() == 0 and not vim.g.started_with_stdin then
					persistence.load({ last = true })
				end
			end,
		})

		vim.api.nvim_create_autocmd("VimLeavePre", {
			group = group,
			callback = function()
				-- Ensure current session updates its mtime, then keep only the 10 newest
				persistence.save()
				prune_old_sessions()
			end,
		})
	end,
}
