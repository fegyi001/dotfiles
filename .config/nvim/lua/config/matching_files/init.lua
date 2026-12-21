local function open_existing_file(path, file_type)
  if vim.fn.filereadable(path) == 1 then
    vim.cmd.edit(vim.fn.fnameescape(path))
  else
    vim.notify(file_type .. " file not found: " .. vim.fn.fnamemodify(path, ":t"), vim.log.levels.WARN)
  end
end

return function(extension, file_type)
  return function()
    local current_file = vim.api.nvim_buf_get_name(0)
    local base_name, ts_extension = current_file:match("^(.+)%.spec%.(tsx?)$")
    if not base_name then
      base_name, ts_extension = current_file:match("^(.+)%.(tsx?)$")
    end
    base_name = base_name or current_file:match("^(.+)%.html$") or current_file:match("^(.+)%.scss$")
    if not base_name then
      vim.notify("Current file is not a TypeScript, HTML or SCSS file", vim.log.levels.WARN)
      return
    end

    local target_file = base_name .. "." .. extension
    if extension == "ts" or extension == "spec.ts" then
      local tsx_file = target_file .. "x"
      local use_tsx_fallback = not ts_extension and vim.fn.filereadable(target_file) == 0
      if ts_extension == "tsx" or (use_tsx_fallback and vim.fn.filereadable(tsx_file) == 1) then
        target_file = tsx_file
      end
    end

    if target_file ~= current_file then
      open_existing_file(target_file, file_type)
    end
  end
end
