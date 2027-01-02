# ghibli.nvim - Ghibli inspired Neovim colorschemes

![ghibli.nvim preview](assets/hero.png)

* **Clean**: Uses fewer colors than popular colorschemes. Only highlight important things.
* **Personal**: Pick your favorite 11 colors to build a new colorscheme easily.

## Palettes

7 (human) hand picked [palettes](https://github.com/liangxianzhe/ghibli.nvim/tree/main/colors).
Click a palette to preview:

<details>
<summary><code>arrietty</code> (light)</summary>

Movie scenes: [Arrietty](https://www.ghibli.jp/works/karigurashi/#frame)

![arrietty](https://github.com/user-attachments/assets/53bf8139-b0af-465f-8fd6-39f7949a52a4)
</details>

<details>
<summary><code>castle_in_the_sky</code></summary>

Movie scenes: [Castle in the Sky](https://www.ghibli.jp/works/laputa/#frame)

![castle_in_the_sky](https://github.com/user-attachments/assets/5323e2f7-76a2-4779-be61-9e727ade42a6)
</details>

<details>
<summary><code>kiki_delivery_service</code></summary>

Movie scenes: [Kiki's Delivery Service](https://www.ghibli.jp/works/majo/#frame)

![kiki_delivery_service](https://github.com/user-attachments/assets/75a9d788-d0cb-41f6-9098-395f775e04e8)
</details>

<details>
<summary><code>moving_castle</code></summary>

Movie scenes: [Howl's Moving Castle](https://www.ghibli.jp/works/howl/#frame)

![moving_castle](https://github.com/user-attachments/assets/929a3ece-a705-435d-b534-55f174207935)
</details>

<details>
<summary><code>porco_rosso</code></summary>

Movie scenes: [Porco Rosso](https://www.ghibli.jp/works/porco/#frame)

![porco_rosso](https://github.com/user-attachments/assets/af34d7cd-f341-4970-832d-18153d1ead76)
</details>

<details>
<summary><code>spirited_away</code></summary>

Movie scenes: [Spirited Away](https://www.ghibli.jp/works/chihiro/#frame)

![spirited_away](https://github.com/user-attachments/assets/d03357e6-7083-478b-983f-f7799c9c5b28)
</details>

<details>
<summary><code>totoro</code> (light)</summary>

Movie scenes: [My Neighbor Totoro](https://www.ghibli.jp/works/totoro/#frame)

![totoro](https://github.com/user-attachments/assets/f7b02def-6ca4-438c-a76d-37333f0f63dd)
</details>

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
