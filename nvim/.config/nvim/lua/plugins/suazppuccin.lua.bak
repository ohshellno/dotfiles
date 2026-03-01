return {
  {
    "ohshellno/suazppuccin",
    name = "suazppuccin",
    lazy = false,
    priority = 1000,
    opts = {
      flavour = "mocha", -- or whatever flavor you're using
      transparent_background = true,
      integrations = {
        -- Add your integrations here if needed
        lualine = false,
        treesitter = true,
        cmp = true,
        gitsigns = true,
      },
    },
    config = function(_, opts)
      require("suazppuccin").setup(opts)
      vim.opt.termguicolors = true
      vim.cmd.colorscheme("suazppuccin")
    end,
  },
  { "LazyVim/LazyVim", opts = {
    colorscheme = "suazppuccin",
  } },
}
