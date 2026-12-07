local augroup = vim.api.nvim_create_augroup("obamax", { clear = true })

-- Utils
vim.api.nvim_create_autocmd("TextYankPost", {
	group = augroup,
	desc = "Highlight yanked text",
	callback = function()
		vim.hl.on_yank()
	end,
})

-- Treesitter AutoCmd
vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("obamax_treesitter", { clear = true }),
	desc = "Start tree-sitter highlighting and indent when a parser exists",
	callback = function(args)
		if not pcall(vim.treesitter.start, args.buf) then
			return
		end
		vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
	end,
})

-- Todo Comment Highlight AutoCmd
vim.api.nvim_create_autocmd("BufWinEnter", {
	group = vim.api.nvim_create_augroup("obamax_todo_comments", { clear = true }),
	desc = "Highlight todo comments in a buffer shown in an existing window",
	callback = function()
		local highlight = require("todo-comments.highlight")
		if highlight.enabled then
			highlight.update()
		end
	end,
})

-- Obsidian AutoCmd
-- conceallevel stays 0 globally; vault notes get 2 so obsidian.nvim's UI works.
-- Must be defined BEFORE require("obsidian").setup() so it runs before the plugin's check.
local vaults = vim.fn.expand("~/vaults")

vim.api.nvim_create_autocmd({ "BufWinEnter", "BufEnter" }, {
	group = vim.api.nvim_create_augroup("obamax_obsidian", { clear = true }),
	desc = "Enable conceal in Obsidian vault notes",
	pattern = vaults .. "/*.md",
	callback = function()
		vim.opt_local.conceallevel = 2
	end,
})
