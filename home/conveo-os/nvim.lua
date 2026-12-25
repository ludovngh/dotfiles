
-- LazyVim, as Omarchy ships it. Plugins install themselves on the first launch.
-- :LazyExtras adds more languages; that choice is kept in ~/.config/nvim/lazyvim.json.
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
  local out = vim.fn.system({
    "git", "clone", "--filter=blob:none", "--branch=stable", "https://github.com/folke/lazy.nvim.git", lazypath,
  })
  if vim.v.shell_error ~= 0 then
    error("Could not download lazy.nvim:\n" .. out)
  end
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  spec = {
    { "LazyVim/LazyVim", import = "lazyvim.plugins", opts = { colorscheme = theme.colorscheme } },
    { import = "lazyvim.plugins.extras.lang.typescript" },
    { import = "lazyvim.plugins.extras.lang.json" },
    { theme.plugin, name = theme.name, priority = 1000, opts = theme.opts },
  },
  -- The config directory is managed by Home Manager, so the lock lives in state.
  lockfile = vim.fn.stdpath("state") .. "/lazy-lock.json",
  install = { colorscheme = { theme.colorscheme, "habamax" } },
  checker = { enabled = false },
})
