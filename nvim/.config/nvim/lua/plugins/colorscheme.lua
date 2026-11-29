return {
  -- { "ellisonleao/gruvbox.nvim" },
  -- { "shaunsingh/nord.nvim" },
  { "catppuccin/nvim", name = "catppuccin", priority = 1000 },

  -- Let LazyVim apply the colorscheme after the plugin is loaded.
  -- (Calling vim.cmd.colorscheme from `init` runs before catppuccin exists.)
  {
    "LazyVim/LazyVim",
    opts = { colorscheme = "catppuccin" },
  },
}
