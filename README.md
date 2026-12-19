# nutriusterm.nvim

![screenshot](./img/neovim2.png)

A _Neovim_ color scheme adapted with the Nutriusterm color palette, while maintaining the directory structure of `tokyonight.nvim`.


## Installation (`lazy.nvim`)

```lua
{
  "gokayburuc/nutriusterm.nvim",
  lazy = false,
  priority = 1000,
  opts = {
    transparent = false,
  },
  config = function(_, opts)
    require("nutriusterm").setup(opts)
    vim.cmd.colorscheme("nutriusterm")
  end,
}
