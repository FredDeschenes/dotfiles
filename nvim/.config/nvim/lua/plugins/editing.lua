local function gh(repo)
  return "https://github.com/" .. repo
end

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
vim.keymap.set("n", "<F5>", "<cmd>UndotreeToggle<CR>", { desc = "Toggle undo tree" })
