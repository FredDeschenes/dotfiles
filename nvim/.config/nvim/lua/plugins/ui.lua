local function gh(repo)
  return "https://github.com/" .. repo
end

vim.pack.add({
  gh("rebelot/kanagawa.nvim"),
  gh("nvim-tree/nvim-web-devicons"),
  gh("nvim-lualine/lualine.nvim"),
  gh("lewis6991/gitsigns.nvim"),
}, { confirm = false })

vim.cmd("colorscheme kanagawa-dragon")
require("gitsigns").setup({})

require("lualine").setup({
  options = {
    theme = "kanagawa",
  },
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

local map = vim.keymap.set
map("n", "<C-n>", "<cmd>Neotree toggle<CR>", { desc = "Toggle file tree" })
map("n", "<Leader>m", "<cmd>Neotree reveal<CR>", { desc = "Reveal current file in tree" })

vim.pack.add({
  gh("OXY2DEV/markview.nvim"),
}, { confirm = false })
require("markview").setup({})

vim.pack.add({
  gh("folke/trouble.nvim"),
}, { confirm = false })

require("trouble").setup({})

map("n", "<Leader>xx", "<cmd>Trouble diagnostics toggle<CR>", { desc = "Toggle diagnostics (Trouble)" })
map("n", "<Leader>xX", "<cmd>Trouble diagnostics toggle filter.buf=0<CR>", { desc = "Toggle buffer diagnostics (Trouble)" })
