local function gh(repo)
  return "https://github.com/" .. repo
end

vim.pack.add({
  gh("neovim/nvim-lspconfig"),
  gh("mason-org/mason.nvim"),
  gh("mason-org/mason-lspconfig.nvim"),
}, { confirm = false })

vim.lsp.config("*", {
  capabilities = require("blink.cmp").get_lsp_capabilities(),
})

vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      runtime = { version = "LuaJIT" },
      completion = { callSnippet = "Replace" },
      diagnostics = { globals = { "vim" } },
      workspace = {
        library = vim.api.nvim_get_runtime_file("", true),
        checkThirdParty = false,
      },
    },
  },
})

require("mason").setup()
require("mason-lspconfig").setup({
  ensure_installed = { "lua_ls", "bashls", "ruff", "basedpyright" },
  automatic_enable = true,
})

vim.diagnostic.config({ virtual_text = true, severity_sort = true })

vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("user_lsp", { clear = true }),
  callback = function(args)
    local opts = function(desc) return { buffer = args.buf, desc = desc } end

    vim.keymap.set("n", "K", vim.lsp.buf.hover, opts("Hover"))
    vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts("Go to definition"))
    vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts("Go to implementation"))
    vim.keymap.set("n", "gr", vim.lsp.buf.references, opts("References"))
    vim.keymap.set("n", "<Leader>rn", vim.lsp.buf.rename, opts("Rename"))
    vim.keymap.set("n", "<Leader>ws", vim.lsp.buf.workspace_symbol, opts("Workspace symbols"))
    vim.keymap.set("n", "<Leader>fs", vim.lsp.buf.format, opts("Format buffer"))
    vim.keymap.set({ "n", "v" }, "<Leader>ca", vim.lsp.buf.code_action, opts("Code action"))
    vim.keymap.set("n", "[d", function() vim.diagnostic.jump({ count = -1 }) end, opts("Previous diagnostic"))
    vim.keymap.set("n", "]d", function() vim.diagnostic.jump({ count = 1 }) end, opts("Next diagnostic"))
  end,
})
