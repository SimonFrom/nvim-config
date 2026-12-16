require("config.options") -- must come first: sets mapleader before lazy loads
require("config.keymaps")
require("config.autocmds")
require("config.lazy")
require("config.theme").load() -- after lazy, so lazy-loaded themes can be applied
