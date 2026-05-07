-- This file simply bootstraps the installation of Lazy.nvim and then calls other files for execution
-- This file doesn't necessarily need to be touched, BE CAUTIOUS editing this file and proceed at your own risk.
local lazypath = vim.env.LAZY or vim.fn.stdpath "data" .. "/lazy/lazy.nvim"

if not (vim.env.LAZY or (vim.uv or vim.loop).fs_stat(lazypath)) then
  -- stylua: ignore
  local result = vim.fn.system({ "git", "clone", "--filter=blob:none", "https://github.com/folke/lazy.nvim.git", "--branch=stable", lazypath })
  if vim.v.shell_error ~= 0 then
    -- stylua: ignore
    vim.api.nvim_echo({ { ("Error cloning lazy.nvim:\n%s\n"):format(result), "ErrorMsg" }, { "Press any key to exit...", "MoreMsg" } }, true, {})
    vim.fn.getchar()
    vim.cmd.quit()
  end
end

vim.opt.rtp:prepend(lazypath)

-- validate that lazy is available
if not pcall(require, "lazy") then
  -- stylua: ignore
  vim.api.nvim_echo({ { ("Unable to load lazy from: %s\n"):format(lazypath), "ErrorMsg" }, { "Press any key to exit...", "MoreMsg" } }, true, {})
  vim.fn.getchar()
  vim.cmd.quit()
end

-- Delete all lines matching the current line
-- Usage: Position cursor on a line and type 'dl' in normal mode
vim.keymap.set('n', 'dl', function()
  local current_line = vim.fn.getline('.')
  local escaped_line = vim.fn.escape(current_line, '/\\')
  vim.cmd('g/\\V' .. escaped_line .. '/d')
end, { 
  desc = 'Delete all lines matching current line',
  noremap = true,
  silent = true 
})

vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = false  -- use actual tab characters
vim.opt.softtabstop = 2

require "lazy_setup"
require "polish"
