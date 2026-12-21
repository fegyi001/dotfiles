-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Replace LazyVim's wrap and spell autocmd in its existing group.
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("lazyvim_wrap_spell", { clear = true }),
  pattern = { "text", "plaintex", "typst", "gitcommit", "markdown" },
  desc = "Enable wrapping and disable spell check for prose filetypes",
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.spell = false
  end,
})

local open_matching_file = require("config.matching_files")

vim.api.nvim_create_user_command("TsOpenHtml", open_matching_file("html", "HTML"), {
  desc = "Open matching HTML file",
})

vim.api.nvim_create_user_command("TsOpenTs", open_matching_file("ts", "TypeScript"), {
  desc = "Open matching TypeScript source file",
})

vim.api.nvim_create_user_command("TsOpenScss", open_matching_file("scss", "SCSS"), {
  desc = "Open matching SCSS file",
})

vim.api.nvim_create_user_command("TsOpenSpec", open_matching_file("spec.ts", "Spec"), {
  desc = "Open matching spec file",
})
