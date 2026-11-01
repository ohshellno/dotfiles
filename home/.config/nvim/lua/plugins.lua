-- Every plugin the NixOS nvf setup loaded. Most load at startup, as there;
-- the lazy ones below are the seven nvf deferred, named as lz.n expects.

-- refactoring.nvim brings lewis6991/async.nvim, whose lua/async.lua shadows
-- the promise-async module nvim-ufo requires. As on NixOS, give ufo a private
-- copy under its own name; this reruns after every ufo install or update.
local function patch_ufo(plugin)
  local root = vim.fn.fnamemodify(plugin.dir, ":h")
  local promise = root .. "/promise-async/lua/async.lua"
  if vim.uv.fs_stat(promise) then
    vim.fn.writefile(vim.fn.readfile(promise), plugin.dir .. "/lua/ufo/lib/promise_async.lua")
  end
  for _, file in ipairs({ "lua/ufo/fold/init.lua", "lua/ufo/preview/init.lua", "lua/ufo/provider/lsp/nvim.lua" }) do
    local path = plugin.dir .. "/" .. file
    local lines = vim.fn.readfile(path)
    for i, line in ipairs(lines) do
      lines[i] = line:gsub("require%('async'%)", "require('ufo.lib.promise_async')")
    end
    vim.fn.writefile(lines, path)
  end
end

local parsers = {
  "c", "cpp", "lua", "vim", "vimdoc", "query", "typescript", "javascript", "tsx",
  "rust", "python", "nix", "go", "gomod", "gosum", "gowork", "gotmpl", "gleam",
  -- noice highlights the cmdline with these; render-markdown embeds these
  "bash", "regex", "html", "latex", "yaml",
}

return {
  -- Core and UI
  { "catppuccin/nvim", name = "catppuccin", priority = 1000 },
  { "folke/which-key.nvim" },
  { "folke/snacks.nvim", priority = 1000 },
  { "folke/noice.nvim" },
  { "akinsho/bufferline.nvim" },
  { "famiu/bufdelete.nvim" },
  { "goolord/alpha-nvim" },
  { "nvim-lualine/lualine.nvim" },
  { "tzachar/highlight-undo.nvim" },
  { "sphamba/smear-cursor.nvim" },
  { "MeanderingProgrammer/render-markdown.nvim" },
  { "MunifTanjim/nui.nvim" },
  { "nvim-lua/plenary.nvim" },
  { "nvim-neotest/nvim-nio" },
  { "lumen-oss/lz.n" },

  -- Treesitter, on the main branch the nvf config targets
  { "nvim-treesitter/nvim-treesitter", branch = "main", build = ":TSUpdate",
    config = function() require("nvim-treesitter").install(parsers) end },
  { "nvim-treesitter/nvim-treesitter-textobjects", branch = "main" },
  { "nvim-treesitter/nvim-treesitter-context" },

  -- mini.nvim modules
  { "nvim-mini/mini.ai" }, { "nvim-mini/mini.align" }, { "nvim-mini/mini.animate" },
  { "nvim-mini/mini.bracketed" }, { "nvim-mini/mini.comment" }, { "nvim-mini/mini.files" },
  { "nvim-mini/mini.hipatterns" }, { "nvim-mini/mini.icons" }, { "nvim-mini/mini.move" },
  { "nvim-mini/mini.operators" }, { "nvim-mini/mini.pairs" }, { "nvim-mini/mini.sessions" },
  { "nvim-mini/mini.splitjoin" }, { "nvim-mini/mini.surround" }, { "nvim-mini/mini.trailspace" },
  { "nvim-mini/mini.visits" },

  -- Editing and navigation
  { "folke/flash.nvim" },
  { "ThePrimeagen/harpoon", branch = "harpoon2" },
  { "m4xshen/hardtime.nvim" },
  { "mbbill/undotree" },
  { "danymat/neogen" },
  { "lewis6991/async.nvim" },
  { "theprimeagen/refactoring.nvim" },
  { "kevinhwang91/promise-async" },
  { "kevinhwang91/nvim-ufo", dependencies = { "kevinhwang91/promise-async" }, build = patch_ufo },
  { "MagicDuck/grug-far.nvim" },
  { "DrKJeff16/project.nvim" },
  { "hedyhli/outline.nvim" },
  { "folke/trouble.nvim" },
  { "folke/todo-comments.nvim" },
  { "kevinhwang91/nvim-bqf" },

  -- Git
  { "lewis6991/gitsigns.nvim" },
  { "tpope/vim-fugitive" },
  { "akinsho/git-conflict.nvim" },
  { "sindrets/diffview.nvim" },

  -- LSP, completion, formatting, linting
  { "kosayoda/nvim-lightbulb" },
  { "nvimtools/none-ls.nvim" },
  { "stevearc/conform.nvim" },
  { "mfussenegger/nvim-lint" },
  { "folke/lazydev.nvim" },
  { "L3MON4D3/LuaSnip" },
  { "rafamadriz/friendly-snippets" },
  { "Saghen/blink.compat" },
  { "mrcjkb/rustaceanvim", version = "^9" },
  -- mojo.nvim keeps its parser in site/parser and checks it there; let it build.
  { "Sarctiann/mojo.nvim", commit = "902303031a50c5832cc8b3d0c465996cd00fd128",
    build = function() require("mojo.treesitter").compile_parser() end },

  -- Testing, tasks, debugging
  { "nvim-neotest/neotest" },
  { "nvim-neotest/neotest-python" },
  { "nvim-neotest/neotest-go" },
  { "rouge8/neotest-rust" },
  { "stevearc/overseer.nvim" },
  { "mfussenegger/nvim-dap" },
  { "theHamsta/nvim-dap-virtual-text" },

  -- Deferred by nvf through lz.n
  { "Saghen/blink.cmp", name = "blink-cmp", version = "1.*", lazy = true },
  { "j-hui/fidget.nvim", name = "fidget-nvim", lazy = true },
  { "linrongbin16/gitlinker.nvim", name = "gitlinker-nvim", lazy = true },
  { "julienvincent/hunk.nvim", name = "hunk-nvim", lazy = true },
  { "rcarriga/nvim-dap-ui", name = "nvim-dap-ui", lazy = true },
  { "nvim-tree/nvim-web-devicons", name = "nvim-web-devicons", lazy = true },
  { "mrjones2014/smart-splits.nvim", name = "smart-splits", lazy = true },
}
