# ghibli.nvim - Ghibli inspired Neovim colorschemes.

![ghibli.nvim preview](assets/hero.png)

* **Clean**: Uses fewer colors than popular colorschemes. Only highlight important things.
* **Personal**: Pick your favorite 11 colors to build a new colorscheme easily.

## Palettes

7 (human) hand picked [palettes](https://github.com/liangxianzhe/ghibli.nvim/tree/main/colors).
Movie scenes are linked in each file:

* `arrietty` (light)
* `castle_in_the_sky`
* `kiki_delivery_service`
* `moving_castle`
* `porco_rosso`
* `spirited_away`
* `totoro` (light)

## Usage

With Neovim's built-in `vim.pack`:

```lua
vim.pack.add({ "https://github.com/liangxianzhe/ghibli.nvim" })
vim.cmd.colorscheme("spirited_away") -- or any palette above
```

Optional setup for transparent background or override mappings:

```lua
require("ghibli").setup({
  transparent = true,
  overrides = function(groups, colors)
    groups.Conditional = { fg = colors.top }  -- Make "if" / "else" pop up.
  end,
})
```

To use your own colors, create a file `colors` folder, for example
`~/.config/nvim/colors/my_awesome_color.lua`:

```lua
require("ghibli").load({
  -- Text
  top        = "#ebcb9a",
  high       = "#74a398",
  normal     = "#d4dcf0",
  low        = "#9eaac4",
  bottom     = "#6f7e99",
  -- UI
  background = "#071624",
  surface    = "#13293e",
  accent     = "#e78383",
  -- Status
  info       = "#74a398",
  warn       = "#ebcb9a",
  error      = "#e78383",
})
```

Then `:colorscheme my_awesome_color`. Light vs. dark background is detected automatically from
`colors.background`.

## Schema

The main design is to only highlight function calls and returns, and hope that could show logic
better when skimming through code.

| Group  | Color      | Usage                           | Example                    |
| ------ | ---------- | ------------------------------- | -------------------------- |
| Text   | top        | Critical code.                  | Function calls, returns.   |
| Text   | high       | Interesting code.               | String constants.          |
| Text   | normal     | Normal code.                    | Variables, identifiers.    |
| Text   | low        | Less interesting code.          | Types, keywords, operators.|
| Text   | bottom     | De-emphasized text.             | Comments, borders.         |
| UI     | background | Normal background.              | Background.                |
| UI     | surface    | Darker (or lighter) background. | Status line, color column. |
| UI     | accent     | Only shown on demand.           | Selection, search, cursor. |
| Status | info       | Information.                    | Git add, LSP info.         |
| Status | warn       | Warning.                        | Git change, LSP warning.   |
| Status | error      | Error.                          | Git delete, LSP error.     |

## Self promotion

Much of [Kiki Lang](https://github.com/kiki-app/kiki-lang) code was written with spirited_away
theme.
