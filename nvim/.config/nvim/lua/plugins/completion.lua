local function gh(repo)
  return "https://github.com/" .. repo
end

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
