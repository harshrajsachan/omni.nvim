<div align="center">
  <h1>Omni</h1>
  <p>One theme. Thirty flavours.</p>
  <p>A collection of carefully crafted colorschemes for <a href="https://github.com/neovim/neovim">Neovim</a>, written in Lua.</p>
</div>

<img src="assets/hero.png" width="1509" height="1186" alt="Omni" />

## Screenshots

<details>
<summary>View theme previews</summary>

| Theme    |          Dark Preview          |            Light Preview            |
| :------- | :----------------------------: | :---------------------------------: |
| Arctic   |  [Preview](assets/arctic.png)  | [Preview](assets/arctic-light.png)  |
| Ash      |   [Preview](assets/ash.png)    |   [Preview](assets/ash-light.png)   |
| Blackout | [Preview](assets/blackout.png) |   [Preview](assets/whiteout.png)    |
| Copper   |  [Preview](assets/copper.png)  | [Preview](assets/copper-light.png)  |
| Crimson  | [Preview](assets/crimson.png)  | [Preview](assets/crimson-light.png) |
| Dusk     |   [Preview](assets/dusk.png)   |  [Preview](assets/dusk-light.png)   |
| Ember    |  [Preview](assets/ember.png)   |  [Preview](assets/ember-light.png)  |
| Frost    |  [Preview](assets/frost.png)   |  [Preview](assets/frost-light.png)  |
| Jade     |   [Preview](assets/jade.png)   |  [Preview](assets/jade-light.png)   |
| Moss     |   [Preview](assets/moss.png)   |  [Preview](assets/moss-light.png)   |
| Ocean    |  [Preview](assets/ocean.png)   |  [Preview](assets/ocean-light.png)  |
| Rose     |   [Preview](assets/rose.png)   |  [Preview](assets/rose-light.png)   |
| Sakura   |  [Preview](assets/sakura.png)  | [Preview](assets/sakura-light.png)  |
| Velvet   |  [Preview](assets/velvet.png)  | [Preview](assets/velvet-light.png)  |
| Void     |   [Preview](assets/void.png)   |  [Preview](assets/void-light.png)   |

</details>

## Installation

Using [lazy.nvim](https://github.com/folke/lazy.nvim):

```lua
{
  "harshrajsachan/omni.nvim",
  lazy = false,
  priority = 1000,

  config = function()
    vim.cmd("colorscheme omni-blackout")
  end,
}
```

Using [vim.pack](https://neovim.io/doc/user/pack.html#vim.pack):

```lua
vim.pack.add({
  "https://github.com/harshrajsachan/omni.nvim",
})

vim.cmd("colorscheme omni-blackout")
```

Blackout is the default Omni flavour.

## Setup

Omni requires no setup function.

```lua
vim.cmd("colorscheme omni-blackout")
```

## Theme Switching

Use any theme directly with `:colorscheme`:

```vim
:colorscheme omni-ocean
```

Light variants use the `-light` suffix:

```vim
:colorscheme omni-ocean-light
```

Switch themes at any time without restarting Neovim.

## Transparency

Transparency is controlled globally through:

```lua
vim.g.omnitheme_transparent = true
```

It must be set **before** loading the colorscheme.

```lua
vim.g.omnitheme_transparent = true
vim.cmd("colorscheme omni-blackout")
```

The setting works with every Omni flavour.
To disable transparency:

```lua
vim.g.omnitheme_transparent = false
vim.cmd("colorscheme omni-blackout")
```

### Transparent Configuration

For a transparent default theme:

```lua
{
  "harshrajsachan/omni.nvim",
  lazy = false,
  priority = 1000,

  config = function()
    vim.g.omnitheme_transparent = true
    vim.cmd("colorscheme omni-blackout")
  end,
}
```

### Theme Switching with Transparency

Transparency remains enabled when switching between Omni themes:

```vim
:colorscheme omni-arctic
:colorscheme omni-ocean
```

To return to an opaque background, disable the option and reload the theme:

```lua
vim.g.omnitheme_transparent = false
vim.cmd("colorscheme omni-ocean")
```

## Plugin Integrations

Omni provides dedicated highlight groups for commonly used Neovim plugins:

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

Plugin highlight groups follow the active Omni palette and are compatible with the transparency setting.

## Language Support

Most languages have sensible defaults through Neovim's built-in syntax and Tree-sitter support.
Omni does not add language-specific highlighting. Instead, it provides semantic highlighting for common constructs such as:

- Keywords
- Functions
- Types
- Variables
- Parameters
- Properties
- Constants
- Strings
- Numbers
- Booleans
- Operators
- Punctuation
- Diagnostics

## Credits

Omni is inspired by the work and ideas of the Neovim colorscheme community.

- [Catppuccin](https://github.com/catppuccin/catppuccin) — inspiration for cohesive palette systems and consistent visual language.
- [Gruvbox](https://github.com/morhetz/gruvbox) — inspiration for balanced syntax colors and dark/light theme design. Created by Pavel Pertsev.
- [koda.nvim](https://github.com/oskarnurm/koda.nvim) — inspiration for minimalist theme design and focused Neovim integration. Created by Oskar Nurm.
