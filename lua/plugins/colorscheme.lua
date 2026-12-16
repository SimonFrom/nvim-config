-- Colorschemes
-- Kanagawa loads at startup; the rest are lazy and load the first time you
-- pick them. Switch with <leader>th (live preview); the choice is remembered
-- (see lua/config/theme.lua).
return {
  -- Kanagawa
  {
    "rebelot/kanagawa.nvim",
    lazy = false, -- load at startup, not on demand
    priority = 1000, -- load before other plugins so their highlights use these colors
    opts = {
      transparent = false,
      theme = "dragon", -- what plain "kanagawa" means: "wave", "dragon" (darker) or "lotus" (light)
      overrides = function(colors)
        local palette = colors.palette
        return {
          LineNr = { fg = palette.fujiGray },
          CursorLineNr = { fg = palette.surimiOrange, bold = true },
          -- transparent floating windows
          NormalFloat = { bg = "none" },
          FloatBorder = { bg = "none" },
          Comment = { fg = "#7f807c", italic = true },
          ["@comment"] = { link = "Comment" }, -- treesitter comments use the same style
          NeoTreeFileStats = { fg = palette.oldWhite }, -- size / type / date values
          NeoTreeFileStatsHeader = { fg = palette.springViolet1, bold = true }, -- column headers
          NeoTreeDotfile = { fg = palette.fujiGray }, -- .git etc. (less faded)
          NeoTreeDimText = { fg = palette.fujiGray },
        }
      end,
    },
    -- the colorscheme itself is applied by config.theme after lazy has loaded
  },

  -- Catppuccin: catppuccin-mocha / -macchiato / -frappe / -latte
  {
    "catppuccin/nvim",
    name = "catppuccin",
    lazy = true,
    opts = {
      custom_highlights = function(colors)
        return {
          LineNr = { fg = colors.overlay1 },
          CursorLineNr = { fg = colors.peach, style = { "bold" } },
        }
      end,
    },
  },

  -- Tokyo Night: tokyonight-night / -storm / -moon / -day
  { "folke/tokyonight.nvim", lazy = true, opts = {} },

  -- Rosé Pine: rose-pine-main / -moon / -dawn
  { "rose-pine/neovim", name = "rose-pine", lazy = true, opts = {} },

  -- Gruvbox
  { "ellisonleao/gruvbox.nvim", lazy = true, opts = {} },

  -- Everforest (soft green)
  {
    "sainnhe/everforest",
    lazy = true,
    init = function()
      vim.g.everforest_background = "medium" -- "hard", "medium" or "soft"
      vim.g.everforest_enable_italic = 1
    end,
  },

  -- Nightfox: nightfox / duskfox / nordfox / terafox / carbonfox / dayfox / dawnfox
  { "EdenEast/nightfox.nvim", lazy = true, opts = {} },

  -- OneDark
  { "navarasu/onedark.nvim", lazy = true, opts = { style = "dark" } },

  -- Cyberdream (high contrast, neon)
  { "scottmckendry/cyberdream.nvim", lazy = true, opts = {} },
}
