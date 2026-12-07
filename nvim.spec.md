# Nvim Configuration

## Workflow

- Read the Spec and implement only the step I name. Add nothing beyond it
- Check your work lightly
  - Neovim start without errors: `nvim --headless +qa`
  - New keymaps exist: `verbose map <key>`
- Don't do test for test, I'll check the behavior after `ZR`

## 0. Prerequisites

### 0.1 Neovim

- Neovim 0.12
  - The config relies on built-ins that landed in 0.12
    - `vim.pack`, `vim.lsp.enable`, and the ui2 message ui

### 0.2 CLI tools

- `git`: `vim.pack` clones plugins with it
- `tree-sitter` CLI and a C compiler: `nvim-treesitter`'s main branchs builds parsers locally
- `curl` and `tar`: parser and blink.cmp binary downloads
- Node.JS + npm or bun: `Mason` installs most language servers through them
- `ripgrep` and `fd` : back the text search and the file finder
- `lazygit` and `git-delta`: The git UI and its diff renderer

### 0.3 Font

- A nerd font
  - Icons appear in the tabline, statusline, completion and file explorer, so a plain font shows boxes

### 0.4 Git

- The config folder is a git repository
- `.gitignore` lists `nvim-pack-lock.json`

## 1. Foundation

### 1.1 Layout

- `~/.config/nvim`: The config root folder
  - `init.lua`: Enables `vim.loader` for faster startup, then requiires thoses files directly, in order:
    1. `obamax.utils`, assigned to the global `Obamax`
    2. `obamax.config.options`, `.keymaps`, `.autocmds`, `.commands`
    3. `obamax.plugins`
  - `lua/obamax`: My config lives here
    - `utils`: Shared helpers
      - `init.lua`: returns a table or helper modules, empty for now. LAter steps add mopdules like `utils/editor.lua`, exposed as `editor`
    - `config/`: plain Neovim settings, one file per name above
    - `plugins/`
      - `init.lua`: will install every plugin in one `vim.pack.add` call, then require each group file
      - Each plugin group gets its own file next to it later (e.g., `ui.lua`), which configures its plugins with `require("<plugin>").setup({...})
      - `keymaps.lua`: every keymap that uses a plugin, required last so all plugins are set up first. Group files hold no keymaps
    - Lua files are indented with tabs, formatted by stylua with its defaults

### 1.2 Leader and basics

- Leader and local leader are **space**
- Mouse is **off**
- Clipboard should copy to system clipboard
- Indent is **2 spaces**: `tabstop`, `shiftwidth` and softabstop` are all **2**.
- `-` counts as part of a word, so `foo-bar` is one word.
  - Fits CSS classes and kebab-case names

### 1.3 Look of the buffer

- **Hybrid** line numbers: `number` + `relativenumber` **on**
- `cursorline` **on**. No wrap, `scrolloff` **10**,m `sidescrolloff` **8**
- `signcolumn` always **on**
  - Text doesn't jump when git or diagnostc marks appear
  - `cmdheight` **0** and one globa statusline (`laststatus` **3**)
  - Maxmises vertical space
  - **rounded** borders on every float `winborder`
  - Popup menu: at most **10** rows, slightly see-through `pumheight` **10** `pumbled` **10**
  - Matching brackets flash briefly (`showmatch` **on**, `matchtime` **2**)
  - Diagonal `/` fill in empty diff area
  - `title` **on**

### 1.4 Search, files, undo

- `ignorecase` + `smartcase` **on**
- `path` adds **on**, `:find` searches subfolders
- `:` completion `wildmode` is `ongest:full`, `full`, `wildignore` skips `*/node_modules/*`, `*.o`, `*.obj`, `*.class`, `*.jar`
  - `swapfile` and `writebackup` **off**. Persistent undo lives in `~/.cache/nvim/undodir`
- Undo survives closing the file. Swap files onl get in the way
- Snappier timing: `updatetime` **300**, `timeoutlen` **500**, `ttimeoutlen` **0**

### 1.5 Splits and folds

- Splits should be created on the right and below the current buffer
- Folds come from `tree-sitter` with `foldlevel` **99**
  - Folds are all open by default and still can be closed by syntax

### 1.6 Messages

- Neovim 0.12's experimental ui2 handles messages. Turn it on at the end of `config/options.lua`
  - Short messagea: corner popup up to **30%** of the screen
    - Make it disappear after **5s**
  - Long output (errors, listings like `:ls`, `:verbose`, sheel commands and their output, progress): a scrollable pager up to **half** the screenm
  - Search count, search pattern, completion, `:` completion list and confirm prompt stay in the command line
  - Output of a command I type goes tyo the command line too, whatever its kind.
    It expands over the bottom of the screenm until the next day, and `Enter` moves it into the pager
  - tiny-cmdline.nvim shows the `:` command line as a float bocx centered left to right, **20%** from the top. It's setup in `plugins/ui.lua`
    - With `cmdheight`0 the command line needs somewhere to appear and near the top is where the eyes already are

### 1.7 Autocmds

- Yank should be visible

### 1.8 Core keymaps

`x` -> Delete without copying
d and p prefixed by <leader> -> delete, paste without changing the yank register
`+` / `-` -> increment and decrement numbers
`<C-a>` -> Selected all
`te` -> Open a new tab
`Tab` and `Shift tab` -> cycle tabs
`ss` and `sv` -> Split
`<C-h>`, `<C-j>`, `<C-k>`, `<C-l>` -> Move between windows
`jk` on insert mode for quickly get back to normal mode
in terminal mode, `<C-x`> exit the terminal and get back to normal mode
in visual mode, J and K move the selection up and down

## 2 Look and feel

### 2.1 Colorscheme

- Merino (`colors/merino.lua`), matching Rex's built-in Merino theme. Rex's Merino is GitHub's Primer palette, so it wraps `github-nvim-theme` (`github_dark_default` / `github_light_default`). Transparent background.
- Light/dark follows the macOS appearance live, like Rex (checked every 3s and on focus). `<leader>us` flips it until the next system switch or restart.

### 2.2 icons

mini.icons, also mockin nvim-web-devicons
One icon source for every plugin

### 2.3 Tabline

Each tab show the active window's file with its icon paddedd with **3** spaces.
Active tab is bold in the palette's accent blue

### 2.4 statusline

- lualine, one globalbar, theme `auto`
  - x position: we can just keep the filetype and its icons

### 2.5 Windows labels

`incline.nvim` shows a filename tag with the corresponding icon in the top right corner of each pane + [+] when unsaved. The tab is hidden when the cursor reach the same line
The active pane's tag is bold in the palette's accent blue

### 2.6 Snacks

- Words: the word is highlighted everywhere in the buffer, ]] and [[ allow me to cycle between occurences
- Smooth scroll is **off**

## 3 Navigation

### 3.1 Picker

- `<leader>ff` or `<leader><leader>` open the file picker including hidden ones
  - `<alt-i>` toggle git ignored files
- `<leader>fb` open buffer picker
- `<leader>fg` open the grep picker including hidden files
- `<leader>fw` Open workspace symbols picker
- `<leader>fs` Open current symbols picker

## 3.2 File explorer Pickers

- Oil.nvim replace netrw and shows hidden files
  - the directory is a buffer and so it use same command for renaming moving and delete files followed by `:w`
- Columns: icon, modified time
- Renaming a file asks the lsp to update imports and saves those edits automatically
- In tabline 2.3, an oil tab shows its directory with no icons. Long path (more than 20) are cut from the left and replaced by ellipsis
- `<leader>e` Open Oil as centered float with live preview with rounded corners
- `q` closes oil

## 4. Syntax

### 4.1 Tree sitter

- nvim-treesitter, main branch
- Ensures parsers
  - markdown
  - css
  - diff
  - go
  - rust
  - http
  - (java|type)script
  - jsdoc
  - json
  - helm
  - yaml
  - docker
  - sql
  - tsx
  - python
  - scss
  - lua
  - luadoc
  - luap
  - toml
  - vim
  - vimdoc
- A FileType Autocmd starts highlighting and treesitter indent whenever a parser exists
- `:TSUpdate` runs on `PackChanged` event.
  - Parsers stay in sync with the plugin version.

### 4.2 Small highlights

- `todo-comments.nvim` for highlighting TODO, WARN, FIXME with defaults
- `nvim-highlight-color` paints hex, rgb, hsl, AINSI and css variable as background
  - Neovim's LSP document color are turned off so colors aren't painted twice.

## 5. Code Smarts

### 5.1 Language servers

- Mason + mason-tool-installer install on start, never auto-update
- Servers to be update:

```lua
local tools = {
  -- LSP servers
  "lua_ls",
  "gopls",
  "ts_ls",
  "tailwindcss",
  "basedpyright",
  "docker_language_server",
  "yamlls",
  "helm-ls",
  "jsonls",
  -- Linters
  "eslint",
  -- Formatters
  "biome",
  "stylua",
  "ruff",
  "prettier",
  "prettierd",
  "goimports",
  "gofumpt",
  "sqlfmt",
  "pgformatter",
  -- DAP
  "delve",
  "debugpy",
}
```

- Every server get file-rename support (`didRename`/`willRename`)

### 5.2 Diagnostic looks

- Underlined, not updated while typing, sorted by severity
- Inline text `● messages` with the source only when there are several
- Gutter icons come from the shared icon set

### 5.3 Per-server settings

- Per server settings live in `after/lsp/<name>.lua`
  - Neovim 0.12 merges automatically, so there's no setup boilerplate
- JSON and JSONC use `jsonls`; YAML uses `yamlls`
  - Configure them in `after/lsp/jsonls.lua` and `after/lsp/yamlls.lua`
  - Use `SchemaStore.nvim` for automatic schema associations based on known filenames in both servers
  - Disable `yamlls`'s built-in schema catalog to avoid duplicate catalog sources
  - Support explicit schemas through JSON's `$schema` property and YAML's `# yaml-language-server: $schema=...` comment, using local files or remote URLs
  - Schemas provide property name and allowed value completions, hover documentation, and validation diagnostics
  - Show schema completions through the existing Blink.cmp integration from 5.4
- After implementation, check manually:
  - Automatic schema completion in `package.json` and a GitHub Actions workflow
  - Completion and validation with explicitly referenced custom schemas in JSON and YAML, covering local files and remote URLs

### 5.4 Completion

- `Blink.cmp` version `^1`
- Every language from 5.1 get also blink.cmp's capabilities
- Auto-brackets after functions. Docs popup after **200ms**
- Menu items are colorized by Treesitter with kind icons from the shared icon set
- In the command line, the menu open by itself for `:` commands only, with nothing preselected

### 5.5 Lsp Keymap

Use Snacks
`gd` definition
`gD` declaration
`gy` type definition
`gR` list reference
`gi` to list implementation
`<leader>ca` Code action

### 5.6 Pairs

use mini pairs with defaults in insert and command mode

### 5.7 Formatting

- conform.nvim formats on save with a **100ms** timeout, falling back to the LSP
- Web files (js, ts, jsx, tsx, json, css, scss, less, html, markdown, mdx, yaml). oxfmt then biome then prettierd then prettier, using the first available
- oxfmt runs only when the project has an oxfmt config, like `.oxfmtrc.json` or a Vite+ `vite.config.ts` so projects using prettier keep their own formatter.
- same for biome with related config files
- lua: stylua
- `:ToggleFormatter` turns format-on-save off or back on for the current buffer with a notification. The command live in `config/command.lua`

## 6. Git

### 6.1 Git Signs and blame

- `gitsigns.nvim` with defaults

## 7. Markdown

### 7.1 Browser preview

- `sammaji/markdown-preview.nvim`, installed with `vim.pack` and configured with defaults in `plugins/notes.lua`
- `:MarkdownPreview` opens a live browser preview of the current Markdown buffer with synchronized scrolling
- `:MarkdownPreviewStop` stops the preview; `:MarkdownPreviewToggle` opens or stops it
- The plugin downloads its pre-built preview server on first use and when it is out of date; no Node.js or build hook is needed
