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
telescope.setup({})
pcall(telescope.load_extension, "fzf")

local builtin = require("telescope.builtin")
local map = vim.keymap.set
map("n", "<Leader>f", builtin.find_files, { desc = "Find files" })
map("n", "<Leader>/", builtin.live_grep, { desc = "Search in files" })
map("n", "<Leader>b", builtin.buffers, { desc = "List buffers" })
