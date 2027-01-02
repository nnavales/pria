![Pria](assets/pria.png)

Pria is a colorscheme of muted metal and luminous color.

## Syntax Highlight

![Pria syntax highlighting](assets/pria_code.png)

## Ports

<details open>
<summary>Neovim</summary>

### lazy.nvim

```lua
{
    "nnavales/pria",
    lazy = false,
    priority = 1000,
    opts = {
        variant = "default",                    -- Palette variant: "default", "01", "02", ... (see lua/pria/palettes/)
        transparent = false,                    -- Disable background color (use terminal background)
        dim = true,                             -- Dim inactive windows
        borders = true,                         -- Show borders around floating windows and popups
        terminal_colors = true,                 -- Set Neovim terminal colors
        styles = {                              -- Syntax element styles
            keywords = {},                      -- if, for, return, break, continue
            functions = {},                     -- foo(), bar(), method calls
            types = {},                         -- class, struct, int, enum
            comments = { italic = false },      -- Line and block comments
            builtins = { italic = true },       -- Built-in variables (self, this, super)
        },
    },
    config = function(_, opts)
        require("pria").setup(opts)
    end,
}
```

Or load it directly:

```lua
vim.cmd.colorscheme("pria")    -- default (also: pria-00)
vim.cmd.colorscheme("pria-01") -- variant 01
```

Each style accepts attributes such as `bold`, `italic`, and `underline`.

Palette variants live in `lua/pria/palettes/`, one file per variant (available as `colorscheme pria`, `pria-00`, `pria-01`, ...). The `palette` table has two layers:

- **Base colors**: named hex values (`blue`, `green`, `rose`, `bg`, ...). This is the single source of truth.
- **Semantic roles**: references to a base color name (`keyword = "blue"`) or a raw hex (`keyword = "#79BCF6"`).

Changing a base color moves every role that points to it. Overriding a role changes only that role. UI derivations (`selection`, `search`, `match`, `git`, `diff`, diagnostics) and base-colored surfaces (icons, lualine, indents) use the base names directly.

```lua
return {
  background = "dark",
  palette = {
    blue = "#64A4B0", -- base: change this...
    green = "#74C9BE",
    keyword = "blue", -- ...and keyword follows
    string = "green",
    success = "green", -- or point any role at another base, or a hex
  },
  ui = {
    match = "blue", -- UI overrides accept palette names or hexes too
  },
}
```

Every variant must define at least the complete set of keys from `default.lua` (surfaces, base colors, and roles); this is validated when the variant loads. Extra base colors and tokens are allowed. Derived tokens can also be overridden in `ui`. Syntax groups consume semantic roles, while icon/lualine color-family groups consume base colors directly.

Lualine themes are included: use `pria` or `pria_transparent`.

</details>

<details>
<summary>bat</summary>

Theme: [`extra/bat/pria.tmTheme`](extra/bat/pria.tmTheme)

```bash
mkdir -p "$(bat --config-dir)/themes"
cp extra/bat/pria.tmTheme "$(bat --config-dir)/themes/"
bat cache --build
```

Add `--theme="pria"` to your bat config.

</details>

<details>
<summary>btop</summary>

Theme: [`extra/btop/pria.theme`](extra/btop/pria.theme)

```bash
mkdir -p "${XDG_CONFIG_HOME:-$HOME/.config}/btop/themes"
cp extra/btop/pria.theme "${XDG_CONFIG_HOME:-$HOME/.config}/btop/themes/"
```

Select the theme from btop's menu (`F2`).

</details>

<details>
<summary>delta</summary>

Config: [`extra/delta/pria.gitconfig`](extra/delta/pria.gitconfig)

Install the bat port first (`extra/bat/pria.tmTheme`), then include the delta config:

```bash
git config --global include.path "$PWD/extra/delta/pria.gitconfig"
```

</details>

<details>
<summary>eza</summary>

Theme: [`extra/eza/theme.yml`](extra/eza/theme.yml)

```bash
mkdir -p ~/.config/eza
cp extra/eza/theme.yml ~/.config/eza/theme.yml
```

</details>

<details>
<summary>fzf</summary>

Theme: [`extra/fzf/pria.sh`](extra/fzf/pria.sh)

Source the snippet from your shell startup file:

```bash
source /path/to/pria/extra/fzf/pria.sh
```

The current snippet targets Bash and Zsh.

</details>

<details>
<summary>herdr</summary>

Theme: [`extra/herdr/pria.toml`](extra/herdr/pria.toml)

Merge the `[theme]` block into `~/.config/herdr/config.toml`, replacing any existing `[theme]` block, then reload:

```bash
herdr server reload-config
```

</details>

<details>
<summary>kitty</summary>

Theme: [`extra/kitty/pria.conf`](extra/kitty/pria.conf)

```bash
mkdir -p ~/.config/kitty/themes
cp extra/kitty/pria.conf ~/.config/kitty/themes/
```

Add this to `kitty.conf`:

```conf
include themes/pria.conf
```

</details>

<details>
<summary>opencode</summary>

Theme: [`extra/opencode/pria.json`](extra/opencode/pria.json)

```bash
mkdir -p ~/.config/opencode/themes
cp extra/opencode/pria.json ~/.config/opencode/themes/
```

Select **Pria** from OpenCode's theme selector.

</details>

<details>
<summary>vim</summary>

Theme: [`extra/vim/pria.vim`](extra/vim/pria.vim)

```bash
mkdir -p ~/.vim/colors
cp extra/vim/pria.vim ~/.vim/colors/
```

```vim
colorscheme pria
```

</details>

## Colors

### Core palette

| Base     | Hex       | RGB                  | Used by                                  |
| -------- | --------- | -------------------- | ---------------------------------------- |
| `bg`     | `#212527` | `rgb(33, 37, 39)`    | Main background                          |
| `bg2`    | `#1C1F21` | `rgb(28, 31, 33)`    | Recessed surfaces: floats and popups     |
| `bg3`    | `#2A2F32` | `rgb(42, 47, 50)`    | Raised surfaces, separators, and borders |
| `fg`     | `#D3D9DA` | `rgb(211, 217, 218)` | Main text, constants                     |
| `fg2`    | `#8A9698` | `rgb(138, 150, 152)` | Secondary text                           |
| `blue`   | `#79BCF6` | `rgb(121, 188, 246)` | Keyword, info                            |
| `cyan`   | `#34DACA` | `rgb(52, 218, 202)`  | Functions and methods                    |
| `sky`    | `#ACEAFE` | `rgb(172, 234, 254)` | Types, hints, titles                     |
| `green`  | `#89E28D` | `rgb(137, 226, 141)` | Strings, success                         |
| `rose`   | `#F7ABD1` | `rgb(247, 171, 209)` | Numbers, booleans, literals              |
| `lilac`  | `#BFBAFA` | `rgb(191, 186, 250)` | Decorators, search                       |
| `silver` | `#A8BEC2` | `rgb(168, 190, 194)` | Members, attributes, structure seed      |
| `yellow` | `#E3B341` | `rgb(227, 179, 65)`  | Warnings                                 |
| `orange` | `#ECA25C` | `rgb(236, 162, 92)`  | Icons                                    |
| `red`    | `#FF7A7A` | `rgb(255, 122, 122)` | Errors                                   |

<details>
<summary>Interface colors</summary>

| Color        | Hex       | RGB                  | Purpose                                                |
| ------------ | --------- | -------------------- | ------------------------------------------------------ |
| `comment`    | `#798486` | `rgb(121, 132, 134)` | Comments                                               |
| `faint`      | `#464D4F` | `rgb(70, 77, 79)`    | Line numbers, disabled text, and non-text UI           |
| `structure`  | `#97ADB1` | `rgb(151, 173, 177)` | Operators, delimiters, and separators                  |
| `selection`  | `#394B5B` | `rgb(57, 75, 91)`    | Visual selection, picker selection, and LSP references |
| `search`     | `#BFBAFA` | `rgb(191, 186, 250)` | Search matches                                         |
| `search_bg`  | `#343740` | `rgb(52, 55, 64)`    | Search match background                                |
| `substitute` | `#BFBAFA` | `rgb(191, 186, 250)` | Substitute highlight                                   |
| `match`      | `#BFBAFA` | `rgb(191, 186, 250)` | Matching brackets and picker matches                   |
| `title`      | `#ACEAFE` | `rgb(172, 234, 254)` | Float, picker, and section titles                      |
| `success`    | `#89E28D` | `rgb(137, 226, 141)` | Success messages and health checks                     |
| `warning`    | `#E3B341` | `rgb(227, 179, 65)`  | Warnings                                               |
| `error`      | `#FF7A7A` | `rgb(255, 122, 122)` | Errors                                                 |
| `info`       | `#79BCF6` | `rgb(121, 188, 246)` | Informational messages                                 |
| `hint`       | `#ACEAFE` | `rgb(172, 234, 254)` | Hints and TODOs                                        |

</details>

<details>
<summary>Diff, git, and diagnostics</summary>

| Color                | Hex                   | RGB                                      | Purpose                              |
| -------------------- | --------------------- | ---------------------------------------- | ------------------------------------ |
| `git.add`            | `#89E28D`             | `rgb(137, 226, 141)`                     | Added files                          |
| `git.change`         | `#ACEAFE`             | `rgb(172, 234, 254)`                     | Modified files                       |
| `git.delete`         | `#FF7A7A`             | `rgb(255, 122, 122)`                     | Deleted files                        |
| `diff.add`           | `#313F37`             | `rgb(49, 63, 55)`                        | Added diff lines                     |
| `diff.change`        | `#2E3A44`             | `rgb(46, 58, 68)`                        | Changed diff lines                   |
| `diff.delete`        | `#413334`             | `rgb(65, 51, 52)`                        | Deleted diff lines                   |
| `diff.text`          | `#33434F`             | `rgb(51, 67, 79)`                        | Changed text within a diff           |
| `diagnostic.error`   | `#E9A8A6` / `#463535` | `rgb(233, 168, 166)` / `rgb(70, 53, 53)` | Error chip foreground / background   |
| `diagnostic.warning` | `#D8C495` / `#403C30` | `rgb(216, 196, 149)` / `rgb(64, 60, 48)` | Warning chip foreground / background |
| `diagnostic.info`    | `#A7C7E4` / `#303D48` | `rgb(167, 199, 228)` / `rgb(48, 61, 72)` | Info chip foreground / background    |
| `diagnostic.hint`    | `#C3E2EC` / `#374448` | `rgb(195, 226, 236)` / `rgb(55, 68, 72)` | Hint chip foreground / background    |

</details>

## MIT

MIT © 2026 Nahuel Navales
