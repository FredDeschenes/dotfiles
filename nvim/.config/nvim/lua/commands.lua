vim.api.nvim_create_user_command("FormatJSON", "%!jq .", { desc = "Format JSON with jq" })
vim.api.nvim_create_user_command("ReplaceTabsWith2Spaces", "%s/\\t/  /ge", { desc = "Replace tabs with two spaces" })
vim.api.nvim_create_user_command("ReplaceTabsWith4Spaces", "%s/\\t/    /ge", { desc = "Replace tabs with four spaces" })
