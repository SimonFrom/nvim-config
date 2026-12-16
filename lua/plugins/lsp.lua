-- Language servers = linting/diagnostics (+ completion via blink.cmp)
--   Lua        -> lua_ls
--   Python     -> ruff (linter) + basedpyright (type checking)
--   TypeScript -> ts_ls (type errors) + eslint (only active if project has an eslint config)
--   C#/Razor   -> roslyn via roslyn.nvim (needs dotnet; handles .cs, .razor, .cshtml)
--   Rust       -> rust-analyzer via rustaceanvim (see plugins/rust.lua)
return {
  {
    "mason-org/mason.nvim",
    opts = {
      -- extra registry that ships the Roslyn server (incl. Razor/Blazor support)
      registries = {
        "github:mason-org/mason-registry",
        "github:Crashdummyy/mason-registry",
      },
    },
  },
  {
    -- C# + Razor/Blazor LSP (Roslyn with Razor co-hosting; replaces omnisharp)
    -- install the server once with :MasonInstall roslyn
    "seblyng/roslyn.nvim",
    ft = { "cs", "razor", "cshtml" },
    dependencies = { "mason-org/mason.nvim" },
    opts = {},
  },
  {
    "mason-org/mason-lspconfig.nvim",
    event = { "BufReadPre", "BufNewFile" },
    -- init runs at startup (before any buffers/diagnostics exist). Calling
    -- vim.diagnostic.config() later, from a lazy-loaded config, re-renders
    -- diagnostics for every cached buffer and crashes on ones already wiped.
    init = function()
      -- Show diagnostics as a virtual line above the affected line
      require("config.diagnostic_above")
      vim.diagnostic.config({
        virtual_text = false,
        virtual_lines_above = true,
        severity_sort = true,
        float = { border = "rounded", source = true },
      })

      -- Never let a language server work on a non-file buffer (neo-tree,
      -- dashboard, prompts): it would parse the UI text as code and report
      -- nonsense errors in it.
      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(args)
          if vim.bo[args.buf].buftype ~= "" then
            vim.schedule(function()
              if vim.api.nvim_buf_is_valid(args.buf) then
                pcall(vim.lsp.buf_detach_client, args.buf, args.data.client_id)
              end
            end)
          end
        end,
      })
    end,
    dependencies = {
      "mason-org/mason.nvim",
      "neovim/nvim-lspconfig", -- provides default server configs
      "saghen/blink.cmp",
    },
    opts = {
      ensure_installed = { "lua_ls", "ruff", "basedpyright", "ts_ls", "eslint" },
      -- calls vim.lsp.enable() for installed servers; omnisharp would clash with roslyn,
      -- rust_analyzer with rustaceanvim
      automatic_enable = { exclude = { "omnisharp", "rust_analyzer" } },
    },
    config = function(_, opts)
      -- Advertise blink.cmp completion capabilities to every server
      vim.lsp.config("*", {
        capabilities = require("blink.cmp").get_lsp_capabilities(),
      })

      -- Make lua_ls aware of the Neovim runtime (no "undefined global vim")
      vim.lsp.config("lua_ls", {
        settings = {
          Lua = {
            runtime = { version = "LuaJIT" },
            diagnostics = { globals = { "vim" } },
            workspace = { library = { vim.env.VIMRUNTIME }, checkThirdParty = false },
          },
        },
      })

      require("mason-lspconfig").setup(opts)

      vim.keymap.set("n", "<leader>cd", vim.diagnostic.open_float, { desc = "Line diagnostics" })
      vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "Code action" })
      vim.keymap.set("n", "<leader>df", vim.lsp.buf.definition, { desc = "Go to definition" })
    end,
  },
}
