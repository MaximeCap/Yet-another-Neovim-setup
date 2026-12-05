local M = {}

local CMD = { "defaults", "read", "-g", "AppleInterfaceStyle" }
local INTERVAL = 3000

-- Last appearance read from macOS, so a manual toggle is only discarded on a real system switch.
local last_system

local function parse(result)
	return result.code == 0 and vim.trim(result.stdout or "") == "Dark" and "dark" or "light"
end

local function apply(mode)
	if vim.o.background ~= mode then
		vim.o.background = mode -- re-sources the colorscheme
	end
end

-- Follows macOS appearance, like Rex. The key is absent in light mode, so a failed read means light.
local function sync()
	vim.system(CMD, { text = true }, function(result)
		local mode = parse(result)
		if mode == last_system then
			return
		end
		last_system = mode
		vim.schedule(function()
			apply(mode)
		end)
	end)
end

-- Sets the background from macOS before the first paint, then keeps following it.
function M.load()
	local ok, result = pcall(function()
		return vim.system(CMD, { text = true }):wait(500)
	end)
	last_system = ok and result.code ~= 124 and parse(result) or "dark"
	vim.o.background = last_system

	-- Leftover from when the toggle was saved across restarts.
	vim.fn.delete(vim.fn.stdpath("state") .. "/background")

	local timer = vim.uv.new_timer()
	timer:start(INTERVAL, INTERVAL, sync)

	local group = vim.api.nvim_create_augroup("obamax_background", { clear = true })
	vim.api.nvim_create_autocmd("FocusGained", { group = group, callback = sync })
	vim.api.nvim_create_autocmd("VimLeavePre", {
		group = group,
		callback = function()
			timer:stop()
			timer:close()
		end,
	})
end

-- Flips light/dark until the next system appearance change or restart.
function M.toggle()
	vim.o.background = vim.o.background == "dark" and "light" or "dark"
end

return M
