<div align="center">
  <h1>OmniTheme</h1>
  <p>One theme. Seven flavours.</p>
  <p>A collection of carefully crafted colorschemes for <a href="https://github.com/neovim/neovim">Neovim</a>, written in Lua.</p>
</div>

<img src="assets/hero.png" width="1509" height="1186" alt="OmniTheme" />

## Flavour Previews

<details>
<summary>Blackout</summary>

### Normal

<img src="assets/blackout.png" alt="Blackout" />

### Transparent

<img src="assets/blackout-transparent.png" alt="Blackout Transparent" />

</details>

<details>
<summary>Moss</summary>

### Normal

<img src="assets/moss.png" alt="Moss" />

### Transparent

<img src="assets/moss-transparent.png" alt="Moss Transparent" />

</details>

<details>
<summary>Dusk</summary>

### Normal

<img src="assets/dusk.png" alt="Dusk" />

### Transparent

<img src="assets/dusk-transparent.png" alt="Dusk Transparent" />

</details>

<details>
<summary>Frost</summary>

### Normal

<img src="assets/frost.png" alt="Frost" />

### Transparent

<img src="assets/frost-transparent.png" alt="Frost Transparent" />

</details>

<details>
<summary>Blossom</summary>

### Normal

<img src="assets/blossom.png" alt="Blossom" />

### Transparent

<img src="assets/blossom-transparent.png" alt="Blossom Transparent" />

</details>

<details>
<summary>Ember</summary>

### Normal

<img src="assets/ember.png" alt="Ember" />

### Transparent

<img src="assets/ember-transparent.png" alt="Ember Transparent" />

</details>

<details>
<summary>Velvet</summary>

### Normal

<img src="assets/velvet.png" alt="Velvet" />

### Transparent

<img src="assets/velvet-transparent.png" alt="Velvet Transparent" />

</details>

## Installation

Using [lazy.nvim:](https://github.com/folke/lazy.nvim)

```lua
{
  "harshrajsachan/omni.nvim",
  lazy = false, -- load during startup if OmniTheme is your main colorscheme
  priority = 1000, -- load before other start plugins

  config = function()
    -- Optional: access OmniTheme's Lua API
    -- local omnitheme = require("omnitheme")

    -- Optional: enable a transparent background.
    -- Must be set before loading the colorscheme.
    -- vim.g.omnitheme_transparent = true

    -- Choose your flavour.
    vim.cmd("colorscheme blackout")
  end,
}
```

Using [vim.pack:](https://neovim.io/doc/user/pack.html#vim.pack)

```lua
vim.pack.add({
  "https://github.com/harshrajsachan/omni.nvim",
})

vim.cmd("colorscheme blackout")
```

Blackout is the default OmniTheme flavour.

## Transparent Theme

Enable transparency before loading your chosen flavour:

```lua
vim.g.omnitheme_transparent = true
vim.cmd("colorscheme frost")
```

You can use transparency with any flavour:

```lua
vim.g.omnitheme_transparent = true
vim.cmd("colorscheme blackout")
```

```lua
vim.g.omnitheme_transparent = true
vim.cmd("colorscheme moss")
```

```lua
vim.g.omnitheme_transparent = true
vim.cmd("colorscheme dusk")
```

```lua
vim.g.omnitheme_transparent = true
vim.cmd("colorscheme blossom")
```

```lua
vim.g.omnitheme_transparent = true
vim.cmd("colorscheme ember")
```

```lua
vim.g.omnitheme_transparent = true
vim.cmd("colorscheme velvet")
```

Disable transparency by setting it to `false` before loading the flavour:

```lua
vim.g.omnitheme_transparent = false
vim.cmd("colorscheme frost")
```

## Selecting Flavours

Use any flavour directly with `:colorscheme`:

```vim
colorscheme blackout
colorscheme moss
colorscheme dusk
colorscheme frost
colorscheme blossom
colorscheme ember
colorscheme velvet
```

You can switch between flavours at any time:

```vim
:colorscheme frost
```

## Default Configuration

OmniTheme requires no setup function.

```lua
vim.cmd("colorscheme blackout")
```

To use a transparent default:

```lua
vim.g.omnitheme_transparent = true
vim.cmd("colorscheme blackout")
```

## Supported Plugins

- [blink.cmp](https://github.com/saghen/blink.cmp)
- [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim)
- [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim)
- [noice.nvim](https://github.com/folke/noice.nvim)
- [nvim-notify](https://github.com/rcarriga/nvim-notify)
- [snacks.nvim](https://github.com/folke/snacks.nvim)
- [which-key.nvim](https://github.com/folke/which-key.nvim)
- [alpha-nvim](https://github.com/goolord/alpha-nvim)
- [neo-tree.nvim](https://github.com/nvim-neo-tree/neo-tree.nvim)
- [leetcode.nvim](https://github.com/kawre/leetcode.nvim)

## Language support

Most languages have sensible defaults thanks to Neovim's built-in syntax and Tree-sitter support, so OmniTheme does not add language-specific highlighting.
