return {
  {
    "akinsho/bufferline.nvim",
    optional = true,
    priority = 1000,
    opts = function(_, opts)
      local ok, integ = pcall(require, "catppuccin.groups.integrations.bufferline")
      if ok then
        local get = integ.get_theme or integ.get
        if type(get) == "function" then
          opts.highlights = get()
        end
      end
      return opts
    end,
  },
}
