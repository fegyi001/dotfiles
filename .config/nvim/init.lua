-- Rex now exports REX_BLOCK alone; rex-navigator.nvim still needs REX_SESSION.
if vim.env.REX_BLOCK and vim.env.REX_BLOCK ~= "" and (not vim.env.REX_SESSION or vim.env.REX_SESSION == "") then
  local rex = vim.env.REX_BIN_DIR and (vim.env.REX_BIN_DIR .. "/rex") or "rex"
  local ok, location = pcall(function()
    local result = vim.system({ rex, "--autostart=false", "--timeout", "2s", "whoami", "--json" }):wait(2500)
    if result.code == 0 then
      return vim.json.decode(result.stdout)
    end
  end)
  if ok and type(location) == "table" and location.block_id == vim.env.REX_BLOCK then
    vim.env.REX_SESSION = location.session_id
  end
end

require("config.lazy")
require("config.icons")
require("config.macros")
