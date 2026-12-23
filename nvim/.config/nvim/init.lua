if vim.fn.has("nvim-0.12") == 0 then
  error("This configuration requires Neovim 0.12 or newer")
end

vim.g.mapleader = " "
vim.g.maplocalleader = " "

local o = vim.opt
o.number = true
o.mouse = "a"
o.scrolloff = 5
o.cursorline = true
o.colorcolumn = "80"
o.termguicolors = true
o.tabstop = 4
o.shiftwidth = 4
o.expandtab = true
o.smartindent = true
o.ignorecase = true
o.smartcase = true
o.splitright = true
o.splitbelow = true
o.signcolumn = "yes"
o.updatetime = 250
o.timeoutlen = 500
o.undofile = true
o.clipboard = "unnamedplus"
o.list = true
o.listchars = { tab = "» ", trail = "·", nbsp = "␣" }
o.fileformats = { "unix", "dos", "mac" }
o.showmode = false

local map = vim.keymap.set
map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })
map("v", "<", "<gv", { desc = "Indent left and keep selection" })
map("v", ">", ">gv", { desc = "Indent right and keep selection" })

vim.api.nvim_create_user_command("FormatJSON", "%!jq .", { desc = "Format JSON with jq" })
vim.api.nvim_create_user_command("ReplaceTabsWith2Spaces", "%s/\\t/  /ge", { desc = "Replace tabs with two spaces" })
vim.api.nvim_create_user_command("ReplaceTabsWith4Spaces", "%s/\\t/    /ge", { desc = "Replace tabs with four spaces" })

local group = vim.api.nvim_create_augroup("user_config", { clear = true })

vim.api.nvim_create_autocmd("TextYankPost", {
  group = group,
  -- callback = function() vim.hl.on_yank() end,
  callback = function() vim.hl.hl_op() end,
})

vim.api.nvim_create_autocmd("BufReadPost", {
  group = group,
  callback = function(args)
    local mark = vim.api.nvim_buf_get_mark(args.buf, '"')
    if mark[1] > 0 and mark[1] <= vim.api.nvim_buf_line_count(args.buf) then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

vim.api.nvim_create_autocmd({ "BufNewFile", "BufRead" }, {
  group = group,
  pattern = "access*.log",
  callback = function() vim.bo.syntax = "httplog" end,
})

local gh = function(repo) return "https://github.com/" .. repo end

vim.pack.add({
  gh("rebelot/kanagawa.nvim"),
  gh("nvim-tree/nvim-web-devicons"),
  gh("nvim-lualine/lualine.nvim"),
}, { confirm = false })

vim.cmd("colorscheme kanagawa-dragon")

require("lualine").setup({
  options = {
    theme = "kanagawa",
  }
})

vim.pack.add({
  gh("nvim-lua/plenary.nvim"),
  gh("MunifTanjim/nui.nvim"),
  { src = gh("nvim-neo-tree/neo-tree.nvim"), version = vim.version.range("3") },
}, { confirm = false })

require("neo-tree").setup({
  close_if_last_window = true,
  filesystem = {
    follow_current_file = { enabled = false },
    filtered_items = {
      visible = true,
      hide_dotfiles = false,
    },
  },
})
map("n", "<C-n>", "<cmd>Neotree toggle<CR>", { desc = "Toggle file tree" })
map("n", "<Leader>m", "<cmd>Neotree reveal<CR>", { desc = "Reveal current file in tree" })

vim.api.nvim_create_autocmd("PackChanged", {
  group = group,
  callback = function(ev)
    local data = ev.data
    if data.spec.name == "telescope-fzf-native.nvim" and data.kind ~= "delete" then
      vim.system({ "make" }, { cwd = data.path }):wait()
    end
  end,
})

vim.pack.add({
  gh("nvim-telescope/telescope.nvim"),
  gh("nvim-telescope/telescope-fzf-native.nvim"),
}, { confirm = false })

local telescope = require("telescope")
telescope.setup({})
pcall(telescope.load_extension, "fzf")

local builtin = require("telescope.builtin")
map("n", "<Leader>f", builtin.find_files, { desc = "Find files" })
map("n", "<Leader>/", builtin.live_grep, { desc = "Search in files" })
map("n", "<Leader>b", builtin.buffers, { desc = "List buffers" })

vim.pack.add({
  gh("tpope/vim-surround"),
  gh("tpope/vim-sleuth"),
  gh("tpope/vim-repeat"),
  gh("windwp/nvim-autopairs"),
  gh("christoomey/vim-tmux-navigator"),
  gh("mbbill/undotree"),
  gh("ntpeters/vim-better-whitespace"),
  gh("FredDeschenes/httplog"),
}, { confirm = false })

require("nvim-autopairs").setup({})
map("n", "<F5>", "<cmd>UndotreeToggle<CR>", { desc = "Toggle undo tree" })

vim.pack.add({
  { src = gh("nvim-treesitter/nvim-treesitter"), version = "main" },
}, { confirm = false })

local ts_languages = {
  "bash", "python", "lua", "vim", "vimdoc", "json", "yaml", "toml",
  "dockerfile", "markdown", "markdown_inline", "groovy", "kotlin",
}
if vim.fn.executable("tree-sitter") == 1 then
  require("nvim-treesitter").install(ts_languages)
end

vim.api.nvim_create_autocmd("FileType", {
  group = group,
  callback = function(args)
    pcall(vim.treesitter.start, args.buf)
  end,
})

vim.pack.add({
  gh("OXY2DEV/markview.nvim"),
}, { confirm = false })
require("markview").setup({})

vim.pack.add({
  { src = gh("saghen/blink.cmp"), version = vim.version.range("1") },
}, { confirm = false })

require("blink.cmp").setup({
  keymap = { preset = "super-tab" },
  completion = {
    documentation = { auto_show = true, auto_show_delay_ms = 250 },
  },
  sources = {
    default = { "lsp", "path", "snippets", "buffer" },
  },
  fuzzy = { implementation = "prefer_rust" },
})

require("lsp")
