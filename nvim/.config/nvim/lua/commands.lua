vim.api.nvim_create_user_command("FormatJSON", function()
  local buf = vim.api.nvim_get_current_buf()
  local input = table.concat(vim.api.nvim_buf_get_lines(buf, 0, -1, false), "\n")
  local process = vim.system({ "jq", "." }, { stdin = true, text = true })
  process:write(input)
  process:write(nil)
  local result = process:wait()

  if result.code ~= 0 then
    local message = vim.trim(result.stderr or "")
    if message == "" then
      message = "jq failed to format the buffer"
    end
    vim.notify(message, vim.log.levels.ERROR, { title = "FormatJSON" })
    return
  end

  local formatted = (result.stdout or ""):gsub("\n$", "")
  if formatted == "" then
    vim.notify("jq produced no output; buffer was not changed", vim.log.levels.ERROR, { title = "FormatJSON" })
    return
  end

  vim.api.nvim_buf_set_lines(buf, 0, -1, false, vim.split(formatted, "\n", { plain = true }))
end, { desc = "Format JSON with jq" })

vim.api.nvim_create_user_command("ReplaceTabsWith2Spaces", "%s/\\t/  /ge", { desc = "Replace tabs with two spaces" })
vim.api.nvim_create_user_command("ReplaceTabsWith4Spaces", "%s/\\t/    /ge", { desc = "Replace tabs with four spaces" })
