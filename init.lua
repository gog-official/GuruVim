vim.g.mapleader = " "

vim.opt.number = true
vim.opt.relativenumber = true

vim.opt.clipboard = "unnamedplus"

vim.keymap.set('n', '<leader>nn', function()
    vim.opt.relativenumber = not vim.opt.relativenumber:get()
end, { desc = 'Toggle relative line numbers' })

vim.keymap.set('i', 'jk', '<Esc>', { desc = 'Exit insert mode' })
vim.keymap.set('n', 'C-h', '<C-w>h', { desc = 'Move to left window' })
vim.keymap.set('n', 'C-j', '<C-w>j', { desc = 'Move to lower window' })
vim.keymap.set('n', 'C-k', '<C-w>k', { desc = 'Move to upper window' })
vim.keymap.set('n', 'C-l', '<C-w>l', { desc = 'Move to right window' })
vim.keymap.set('n', 'y', '"+y', { desc = 'yankie yankie' })
vim.keymap.set('n', 'p', '"+p', { desc = 'yankie yankie' })

vim.keymap.set('v', 'J', ":m '>+1<CR>gv=gv", { desc = 'Move selected text down' })
vim.keymap.set('v', 'K', ":m '<-2<CR>gv=gv", { desc = 'Move selected text up' })
local diagnostics_active = true
vim.keymap.set("n", "<leader>td", function()
  diagnostics_active = not diagnostics_active
  if diagnostics_active then
    vim.diagnostic.enable()
    print("Diagnostics enabled")
  else
    vim.diagnostic.disable()
    print("Diagnostics disabled")
  end
end, { desc = "Toggle diagnostics" })
-- The setup config table shows all available config options with their default values:

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  spec = {
    { import = "plugins" },
  },
})
require("oil").setup()
vim.lsp.log.set_level(vim.lsp.log_levels.DEBUG)
-- vim.cmd[[colorscheme tokyonight-night]]
