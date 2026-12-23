if vim.fn.has("nvim-0.12") == 0 then
  error("This configuration requires Neovim 0.12 or newer")
end

vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("options")
require("keymaps")
require("commands")
require("autocmds")

require("plugins.ui")
require("plugins.search")
require("plugins.editing")
require("plugins.treesitter")
require("plugins.completion")

require("lsp")
