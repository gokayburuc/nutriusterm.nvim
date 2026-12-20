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
```

## Markdown rendering

Markdown highlights are enabled by default. Heading levels can be customized,
and support for `render-markdown.nvim` can be toggled:

```lua
require("nutriusterm").setup({
  markdown = {
    enabled = true,
    conceal_markers = true,
    headings = {
      [1] = { bold = true },
      [6] = { italic = true },
    },
    integrations = {
      render_markdown = true,
    },
  },
})
```

## Plugin support

The colorscheme includes highlight groups for Telescope.nvim and Snacks.nvim,
including their picker, preview, prompt, selection, input, and notifier UI.
