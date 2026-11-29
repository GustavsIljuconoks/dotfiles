return {
  {
    "mfussenegger/nvim-lint",
    opts = {
      linters = {
        -- LazyVim's markdown extra lints with markdownlint-cli2 (not markdownlint).
        -- cli2 has no `--disable` flag; rules are turned off in a config file instead.
        ["markdownlint-cli2"] = {
          args = { "--config", vim.fn.stdpath("config") .. "/markdownlint.yaml" },
        },
      },
    },
  },
}
