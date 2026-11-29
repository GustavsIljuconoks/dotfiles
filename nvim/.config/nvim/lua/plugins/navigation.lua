-- Keymaps live in `keys` (not inside `config`) so lazy.nvim creates them at startup
-- and loads the plugin on first use. Defining them in `config` meant they did not
-- exist until the plugin had already been loaded some other way.
return {
  {
    "nvim-telescope/telescope.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    cmd = "Telescope",
    keys = {
      { "<leader>ff", function() require("telescope.builtin").find_files() end, desc = "Find Files" },
      { "<leader>fg", function() require("telescope.builtin").live_grep() end, desc = "Live Grep" },
      { "<leader>fb", function() require("telescope.builtin").buffers() end, desc = "Find Buffers" },
      { "<leader>fh", function() require("telescope.builtin").help_tags() end, desc = "Find Help" },
    },
  },
  {
    "ThePrimeagen/harpoon",
    branch = "harpoon2",
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {},
    keys = function()
      local harpoon = require("harpoon")
      local keys = {
        { "<leader>hh", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end, desc = "[H]arpoon menu" },
        { "<leader>ha", function() harpoon:list():add() end, desc = "[H]arpoon [A]dd" },
      }
      for i = 1, 4 do
        keys[#keys + 1] = {
          "<leader>h" .. i,
          function() harpoon:list():select(i) end,
          desc = "[H]arpoon [" .. i .. "]",
        }
      end
      return keys
    end,
  },
}
