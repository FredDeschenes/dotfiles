local function gh(repo)
  return "https://github.com/" .. repo
end

vim.pack.add({
  { src = gh("nvim-treesitter/nvim-treesitter"), version = "main" },
}, { confirm = false })

local languages = {
  "bash", "python", "lua", "vim", "vimdoc", "json", "yaml", "toml",
  "dockerfile", "markdown", "markdown_inline", "groovy", "kotlin",
}
if vim.fn.executable("tree-sitter") == 1 then
  require("nvim-treesitter").install(languages)
end

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("user_treesitter", { clear = true }),
  callback = function(args)
    pcall(vim.treesitter.start, args.buf)
  end,
})
