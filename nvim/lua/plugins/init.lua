-- Plugin specifications
return {
  -- Import plugin configs
  { import = "plugins.lsp" },
  { import = "plugins.completion" },
  { import = "plugins.treesitter" },
  { import = "plugins.ui" },

  -- Color scheme
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      vim.cmd([[colorscheme tokyonight-night]])
    end,
  },

  -- Mini.nvim modules
  {
    "echasnovski/mini.nvim",
    version = false,
    config = function()
      -- Auto-pair brackets
      require("mini.pairs").setup()

      -- Comment toggling (gcc, gc in visual mode)
      require("mini.comment").setup()

      -- Surround text objects (sa, sd, sr)
      require("mini.surround").setup()

      -- Simple statusline
      require("mini.statusline").setup({
        use_icons = true,
        set_vim_settings = false,
      })
    end,
  },

  -- Git signs in gutter
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      require("gitsigns").setup({
        signs = {
          add = { text = "+" },
          change = { text = "~" },
          delete = { text = "_" },
          topdelete = { text = "‾" },
          changedelete = { text = "~" },
        },
      })
    end,
  },

  -- Better syntax highlighting for various languages
  {
    "sheerun/vim-polyglot",
    event = { "BufReadPre", "BufNewFile" },
  },
}
