return {
  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      -- Replace the right section with diagnostic summary (Helix style)
      opts.sections.lualine_z = {
        {
          function()
            local d = vim.diagnostic.count(0)
            local e = d[vim.diagnostic.severity.ERROR] or 0
            local w = d[vim.diagnostic.severity.WARN] or 0
            return string.format("E:%d W:%d", e, w)
          end,
          color = { fg = "#FF7A7A" },
        },
      }
    end,
  },
}
