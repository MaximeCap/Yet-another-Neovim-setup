-- Merino: Rex's built-in Merino theme is GitHub's Primer palette, so this wraps github-nvim-theme.
-- The github themes force their own 'background', so this wrapper picks the variant from the
-- current 'background'; Neovim re-sources this file on every light/dark switch.
local variant = vim.o.background == "light" and "github_light_default" or "github_dark_default"
vim.cmd.highlight("clear")
-- Not :colorscheme, which Neovim ignores when nested inside another colorscheme.
require("github-theme").load({ theme = variant })
vim.g.colors_name = "merino"

-- Active tab and active pane tag in the accent blue (Rex's Merino cursor color).
local spec = require("github-theme.spec").load(variant)
local accent = spec.palette.accent.fg
vim.api.nvim_set_hl(0, "TabLineSel", { fg = accent, bold = true })
vim.api.nvim_set_hl(0, "InclineNormal", { fg = accent, bg = spec.bg0, bold = true })
