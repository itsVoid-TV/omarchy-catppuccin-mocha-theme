-- Catppuccin Mocha (Omarchy) — optional Neovim/LazyVim extra.
--
-- Install: copy this file to ~/.config/nvim/lua/plugins/catppuccin-mocha.lua
-- and restart Neovim. Remove it again to fall back to Omarchy's generated
-- theme (currently aether.nvim from colors.toml).
--
-- The file pins Neovim to the Catppuccin Mocha flavor with the palette from
-- this theme's colors.toml and transparent backgrounds. Omarchy regenerates
-- lua/plugins/theme.lua on theme switches and its hot-reload hook re-applies
-- that theme, so this plugin re-applies Catppuccin after a LazyReload as well.
-- Because Omarchy 4 does not stage *.lua files from a cloned theme repo, this
-- has to live in the user's Neovim config (see README).

local mocha = {
  base = "#1e1e2e",
  mantle = "#181825",
  crust = "#11111b",

  surface0 = "#2a2a3e",
  surface1 = "#3d3d50",
  surface2 = "#5c637a",
  overlay0 = "#5c637a",
  overlay1 = "#7c7f99",
  overlay2 = "#7c7f99",

  subtext0 = "#cdd6f4",
  subtext1 = "#cdd6f4",
  text = "#e4e6e9",

  red = "#ed8796",
  maroon = "#ed8796",
  flamingo = "#f19fab",
  peach = "#f5a97f",
  yellow = "#f9e2af",
  green = "#a6da95",
  teal = "#89dceb",
  sky = "#89dceb",
  sapphire = "#89dceb",
  blue = "#89b4fa",
  lavender = "#89b4fa",
  mauve = "#c6a0f6",
  pink = "#d1b3f8",
}

-- Omarchy's default plugin/after/transparency.lua clears a few groups that
-- catppuccin.nvim's own transparent_background option leaves tinted (Pmenu,
-- CursorLine, ...). Source it after applying the colorscheme so both the
-- startup and the theme hot-reload path end up fully transparent.
local function source_transparency()
  local file = vim.fn.stdpath("config") .. "/plugin/after/transparency.lua"
  if vim.fn.filereadable(file) == 1 then
    vim.cmd.source(file)
  end
end

local function apply_colorscheme()
  if vim.fn.exists(":colorscheme") == 0 then
    return
  end
  local ok = pcall(vim.cmd.colorscheme, "catppuccin-mocha")
  if ok then
    source_transparency()
    vim.cmd("redraw!")
  end
end

return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    lazy = false,
    priority = 1000,
    opts = {
      flavour = "mocha",
      background = { light = "mocha", dark = "mocha" },
      -- Transparency is built into catppuccin.nvim; no extra plugin needed.
      transparent_background = true,
      float = {
        transparent = true,
        solid = false,
      },
      term_colors = true,
      color_overrides = {
        mocha = mocha,
      },
    },
    config = function(_, opts)
      require("catppuccin").setup(opts)
      apply_colorscheme()

      -- Omarchy's theme-hotreload re-applies the generated theme after a
      -- LazyReload; run afterwards so the pinned colorscheme stays active.
      local group = vim.api.nvim_create_augroup("CatppuccinMochaPin", { clear = true })
      vim.api.nvim_create_autocmd("User", {
        group = group,
        pattern = "LazyReload",
        callback = function()
          vim.defer_fn(apply_colorscheme, 150)
        end,
      })
    end,
  },
}
