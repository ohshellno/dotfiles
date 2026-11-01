-- Leaders must be set before lazy.nvim reads any keymaps.
vim.g.mapleader = " "
vim.g.maplocalleader = ","

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
  vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable",
    "https://github.com/folke/lazy.nvim.git", lazypath })
end
vim.opt.rtp:prepend(lazypath)

-- lz.n loads its lazy plugins by name; hand that to lazy.nvim instead of
-- :packadd, since lazy.nvim keeps plugins outside the packpath.
vim.g.lz_n = {
  load = function(name)
    require("lazy").load({ plugins = { name } })
  end,
}

require("lazy").setup(require("plugins"), {
  defaults = { lazy = false },
  install = { colorscheme = { "catppuccin" } },
  change_detection = { notify = false },
  -- No plugin here needs luarocks; skip it so :checkhealth lazy stays clean.
  rocks = { enabled = false },
})

require("nvf")
