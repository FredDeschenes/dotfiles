local function gh(repo)
  return "https://github.com/" .. repo
end

vim.api.nvim_create_autocmd("PackChanged", {
  group = vim.api.nvim_create_augroup("user_search_plugins", { clear = true }),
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
telescope.setup({
  pickers = {
    find_files = {
      follow = true,
    },
    live_grep = {
      additional_args = { "-L" },
    },
  },
})
pcall(telescope.load_extension, "fzf")

local builtin = require("telescope.builtin")
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })
