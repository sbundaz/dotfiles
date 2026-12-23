local config = vim.fn.stdpath("config") .. "/.markdownlint-cli2.jsonc"

return {
  {
    "mfussenegger/nvim-lint",
    opts = {
      linters = {
        ["markdownlint-cli2"] = { args = { "--config", config, "-" } },
      },
    },
  },
  {
    "stevearc/conform.nvim",
    opts = {
      formatters = {
        ["markdownlint-cli2"] = { prepend_args = { "--config", config } },
      },
    },
  },
  {
    "MeanderingProgrammer/render-markdown.nvim",
    opts = { code = { border = "thin" } },
  },
}
