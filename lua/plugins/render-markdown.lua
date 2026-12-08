return {
  "MeanderingProgrammer/render-markdown.nvim",
  ft = { "markdown" },
  dependencies = {
    "nvim-treesitter/nvim-treesitter", -- uses the markdown + markdown_inline parsers
    "nvim-tree/nvim-web-devicons",     -- icons for code block languages
  },
  opts = {
    -- show raw markdown on the cursor line in insert mode, rendered everywhere else
    render_modes = { "n", "c", "t" },
    code = { sign = false, width = "block", right_pad = 1 },
    heading = { sign = false },
    completions = { blink = { enabled = true } },
  },
  keys = {
    { "<leader>mr", "<cmd>RenderMarkdown toggle<cr>", ft = "markdown", desc = "Toggle markdown rendering" },
  },
}
