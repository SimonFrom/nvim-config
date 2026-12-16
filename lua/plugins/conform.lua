-- Formatters (installed via :Mason)
--   Lua        -> stylua
--   Python     -> ruff (organize imports + format)
--   TypeScript -> prettierd (daemon, fast), falls back to prettier
--   C#         -> csharpier
--   Rust       -> rustfmt (from rustup, not Mason)
return {
  {
    "stevearc/conform.nvim",
    event = "BufWritePre",
    cmd = "ConformInfo",
    keys = {
      {
        "<leader>lf",
        function()
          require("conform").format({ async = true, lsp_format = "fallback" })
        end,
        mode = { "n", "v" },
        desc = "Format buffer",
      },
    },
    opts = {
      formatters_by_ft = {
        lua = { "stylua" },
        python = { "ruff_organize_imports", "ruff_format" },
        javascript = { "prettierd", "prettier", stop_after_first = true },
        javascriptreact = { "prettierd", "prettier", stop_after_first = true },
        typescript = { "prettierd", "prettier", stop_after_first = true },
        typescriptreact = { "prettierd", "prettier", stop_after_first = true },
        cs = { "csharpier" },
        rust = { "rustfmt" },
      },
      formatters = {
        -- match your 2-space indent (stylua defaults to tabs)
        stylua = { prepend_args = { "--indent-type", "Spaces", "--indent-width", "2" } },
      },
      -- Format on save; fall back to the LSP formatter if no tool is available
      format_on_save = { timeout_ms = 3000, lsp_format = "fallback" },
    },
  },
}
