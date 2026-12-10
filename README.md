# patagonia.nvim

A soft purple colorscheme for Neovim, in two variants:

- **dawn**: light, on a lavender page with a pale gold gutter
- **dusk**: dark, on deep purple with gold accents

It switches between them automatically with your terminal's light or dark mode. Matching
[Ghostty](https://ghostty.org) themes are included.

<!-- Screenshots: replace with real ones -->
| dawn | dusk |
|---|---|
| ![dawn](https://placehold.co/600x400?text=dawn) | ![dusk](https://placehold.co/600x400?text=dusk) |

## Features

- Light and dark variants that colour code the same way: violet keywords, purple
  functions, teal types, raspberry strings, orange constants, blue properties
- Treesitter, LSP semantic tokens and diagnostics
- Plugin support: Telescope, Neo-tree, nvim-cmp, Gitsigns, which-key, lazy.nvim,
  Mason, alpha-nvim, Fugitive, Copilot
- A matching [lualine](https://github.com/nvim-lualine/lualine.nvim) theme
- Optional transparent background
- Colours and highlights you can override from your config

Requires Neovim 0.9 or newer with `termguicolors` (on by default in 0.10+ when your
terminal supports it).

## Install

[lazy.nvim](https://github.com/folke/lazy.nvim):

```lua
{
  "vishnupeas/patagonia.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    vim.cmd.colorscheme("patagonia")
  end,
}
```

[vim-plug](https://github.com/junegunn/vim-plug):

```vim
Plug 'vishnupeas/patagonia.nvim'
colorscheme patagonia
```

## Usage

| Command | Variant |
|---|---|
| `:colorscheme patagonia` | dawn when `background` is light, dusk when it's dark. Follows your terminal automatically. |
| `:colorscheme patagonia-dawn` | always dawn |
| `:colorscheme patagonia-dusk` | always dusk |

### lualine

With `theme = "auto"`, lualine picks up the Patagonia theme on its own. To set it
explicitly:

```lua
require("lualine").setup({ options = { theme = "patagonia" } })
```

## Configuration

Call `setup()` before `:colorscheme`. These are the defaults:

```lua
require("patagonia").setup({
  -- No editor background, so your terminal's background (and any background
  -- image) shows through. Floating windows, the gutter and the cursor line stay solid.
  transparent = false,

  -- Set the 16 colours used by :terminal.
  terminal_colors = true,

  -- Change colours before highlights are built.
  -- `colors.name` is "dawn" or "dusk".
  on_colors = function(colors) end,

  -- Change or add highlight groups before they're applied.
  on_highlights = function(highlights, colors) end,
})
```

Example:

```lua
require("patagonia").setup({
  transparent = true,
  on_colors = function(colors)
    if colors.name == "dawn" then
      colors.gutter = "#f7d48c" -- a stronger gold gutter in dawn
    end
  end,
  on_highlights = function(hl, c)
    hl.Comment = { fg = c.grey } -- comments without italics
  end,
})
```

Some colour names you can use in `on_colors` and `on_highlights`: `bg`, `fg`, `gutter`,
`cursorline`, `selection`, `grey` (comments), `violet`, `purple`, `teal`, `blue`,
`raspberry`, `magenta`, `copper`, `gold`, `error`. The syntax roles `keyword`, `fn`,
`type`, `string`, `constant`, `number`, `property` and `special` point at these. Set a
role to recolour that kind of code, for example `colors.keyword = colors.magenta`. See
[`lua/patagonia/palette.lua`](lua/patagonia/palette.lua) for all of them.

## Extras

### Ghostty

[`extras/ghostty`](extras/ghostty) has `patagonia` (dark) and `patagonia-dawn` (light).
Copy them into `~/.config/ghostty/themes/`, then in your Ghostty config:

```
theme = light:patagonia-dawn,dark:patagonia
```

Ghostty then follows your system appearance, and Neovim follows Ghostty.

## Credits

- The idea of a coloured gutter and cursor line comes from
  [silent.vim](https://github.com/vim-scripts/silent.vim) by Pascal Vasilii.

## License

[MIT](LICENSE)
