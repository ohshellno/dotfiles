-- Dev-focused lualine for LazyVim
-- - No Git, no filename (you said tmux handles those)
-- - Powerline separators
-- - Mode adapts to window width: full when wide, 1-letter when narrow
return {
  "nvim-lualine/lualine.nvim",
  opts = function(_, opts)
    ---------------------------------------------------------------------------
    -- Settings you will likely tweak
    ---------------------------------------------------------------------------
    local MODE_WIDE_COLS = 100 -- ≥ this width → show full mode; otherwise 1-letter

    ---------------------------------------------------------------------------
    -- Helpers
    ---------------------------------------------------------------------------
    local function lsp_clients()
      local names = {}
      for _, c in pairs(vim.lsp.get_clients({ bufnr = 0 })) do
        if c.name ~= "null-ls" then
          table.insert(names, c.name)
        end
      end
      return #names > 0 and (" " .. table.concat(names, ",")) or ""
    end

    local function mode_fmt(s)
      return (vim.o.columns >= MODE_WIDE_COLS) and s or s:sub(1, 1)
    end

    ---------------------------------------------------------------------------
    -- Components (curate as you like)
    ---------------------------------------------------------------------------
    local ModeAdaptive = { "mode", fmt = mode_fmt } -- NORMAL vs N/I/V/…
    local Diagnostics = {
      "diagnostics",
      sources = { "nvim_diagnostic" },
      sections = { "error", "warn", "info", "hint" },
      symbols = { error = "E:", warn = "W:", info = "I:", hint = "H:" },
      colored = true,
      update_in_insert = false,
      always_visible = false,
    }
    local LspNames = { lsp_clients } -- empty when no LSP
    local FileType = { "filetype" }
    local Progress = { "progress" }
    local Location = { "location" }

    ---------------------------------------------------------------------------
    -- Layout (LEFT: a,b,c)  (RIGHT: x,y,z)
    -- Intentionally no Git or filename anywhere.
    ---------------------------------------------------------------------------
    opts.sections = {
      lualine_a = { ModeAdaptive }, -- mode (adaptive)
      lualine_b = { Diagnostics }, -- diagnostics near the code context
      lualine_c = {},

      lualine_x = { LspNames, FileType },
      lualine_y = { Progress },
      lualine_z = { Location },
    }

    -- Inactive windows: concise but useful
    opts.inactive_sections = {
      lualine_a = { ModeAdaptive },
      lualine_b = {},
      lualine_c = {},
      lualine_x = {},
      lualine_y = {},
      lualine_z = { Location },
    }

    ---------------------------------------------------------------------------
    -- Look & feel (Powerline)
    ---------------------------------------------------------------------------
    opts.options = vim.tbl_deep_extend("force", opts.options or {}, {
      globalstatus = true,
      section_separators = { left = "", right = "" }, -- A↔B↔C and X↔Y↔Z
      component_separators = { left = "", right = "" }, -- inside a section
      theme = "auto", -- follow your colorscheme; swap with a table below to force colors
    })

    ---------------------------------------------------------------------------
    -- Optional: force your own per-mode palette (uncomment to use)
    -- Powerline blocks pop more if adjacent sections have distinct backgrounds.
    ---------------------------------------------------------------------------
    opts.options.theme = {
      normal = {
        a = { fg = "#1e1e2e", bg = "#a6e3a1", gui = "bold" }, -- left block
        b = { fg = "#cdd6f4", bg = "#2b2d3a" }, -- mid-left
        c = { fg = "#cdd6f4", bg = "#232536" }, -- center-left/right
      },
      insert = {
        a = { fg = "#1e1e2e", bg = "#89b4fa", gui = "bold" },
        b = { fg = "#cdd6f4", bg = "#2b2d3a" },
        c = { fg = "#cdd6f4", bg = "#232536" },
      },
      visual = {
        a = { fg = "#1e1e2e", bg = "#f5c2e7", gui = "bold" },
        b = { fg = "#cdd6f4", bg = "#2b2d3a" },
        c = { fg = "#cdd6f4", bg = "#232536" },
      },
      replace = {
        a = { fg = "#1e1e2e", bg = "#f38ba8", gui = "bold" },
        b = { fg = "#cdd6f4", bg = "#2b2d3a" },
        c = { fg = "#cdd6f4", bg = "#232536" },
      },
      command = {
        a = { fg = "#1e1e2e", bg = "#fab387", gui = "bold" },
        b = { fg = "#cdd6f4", bg = "#2b2d3a" },
        c = { fg = "#cdd6f4", bg = "#232536" },
      },
      inactive = {
        a = { fg = "#a6adc8", bg = "#313244", gui = "bold" },
        b = { fg = "#a6adc8", bg = "#1f2230" },
        c = { fg = "#a6adc8", bg = "#1f2230" },
      },
    }
    return opts
  end,
}
