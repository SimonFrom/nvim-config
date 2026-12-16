-- Rust: rustaceanvim runs rust-analyzer itself (don't enable it via mason-lspconfig).
-- rust-analyzer comes from rustup (`rustup component add rust-analyzer`),
-- so it always matches the installed toolchain. Formatting is rustfmt via conform.
-- Docs: :help rustaceanvim
return {
  {
    "mrcjkb/rustaceanvim",
    version = "^9",
    lazy = false, -- the plugin lazy-loads itself on Rust files
    init = function()
      vim.g.rustaceanvim = {
        server = {
          -- Arch's rustup package has no rust-analyzer proxy in /usr/bin, so
          -- ask rustup where the toolchain's binary is (respects rust-toolchain files)
          cmd = function()
            local path = vim.trim(vim.fn.system({ "rustup", "which", "rust-analyzer" }))
            if vim.v.shell_error == 0 and path ~= "" then
              return { path }
            end
            return { "rust-analyzer" }
          end,
          on_attach = function(_, bufnr)
            local function map(lhs, rhs, desc)
              vim.keymap.set("n", lhs, rhs, { buffer = bufnr, desc = desc })
            end
            map("<leader>rr", function() vim.cmd.RustLsp("runnables") end, "Run (pick target)")
            map("<leader>rt", function() vim.cmd.RustLsp("testables") end, "Test (pick test)")
            map("<leader>rl", function() vim.cmd.RustLsp({ "runnables", bang = true }) end, "Rerun last")
            map("<leader>re", function() vim.cmd.RustLsp({ "explainError", "current" }) end, "Explain error")
            map("<leader>rd", function() vim.cmd.RustLsp({ "renderDiagnostic", "current" }) end, "Full compiler message")
            map("<leader>rm", function() vim.cmd.RustLsp("expandMacro") end, "Expand macro")
            map("<leader>rc", function() vim.cmd.RustLsp("openCargo") end, "Open Cargo.toml")
            map("<leader>rh", function()
              vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = bufnr }), { bufnr = bufnr })
            end, "Toggle inlay hints")
            -- rust-analyzer's hover has actions (go to type, run test, ...)
            map("K", function() vim.cmd.RustLsp({ "hover", "actions" }) end, "Hover (with actions)")
          end,
          default_settings = {
            ["rust-analyzer"] = {
              -- run clippy instead of `cargo check` on save: more (and friendlier) hints
              check = { command = "clippy" },
              cargo = { allFeatures = true },
            },
          },
        },
      }
    end,
  },
  {
    -- Cargo.toml: crate versions, completion, and update hints
    "saecki/crates.nvim",
    version = "^0.7",
    event = { "BufRead Cargo.toml" },
    opts = {
      completion = { crates = { enabled = true } },
      lsp = { enabled = true, actions = true, completion = true, hover = true },
    },
  },
  {
    "folke/which-key.nvim",
    optional = true,
    opts = { spec = { { "<leader>r", group = "Rust" } } },
  },
}
