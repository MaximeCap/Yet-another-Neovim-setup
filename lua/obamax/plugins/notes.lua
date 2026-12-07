vim.g.obsidian_default_keymap = false

require("obsidian").setup({
 legacy_commands = false,
 workspaces = {
  { name = "personal", path = "~/vaults/personal" },
  { name = "work", path = "~/vaults/work" },
 },
 notes_subdir = "notes",
 new_notes_location = "notes_subdir",
 daily_notes = { folder = "daily" },
 picker = { name = "snacks.picker" },
})

require("markdown-preview").setup({})
