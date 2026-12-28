# Catppuccin Mocha — Omarchy Theme

[![Listed on Omarchy Theme Marketplace](https://themes.omarchy.org/badge-logo.svg)](https://themes.omarchy.org/themes/catppuccin-mocha)

A cozy, dark **Catppuccin Mocha**-inspired theme for **Omarchy**, bundled with a curated collection of pixel-art, atmospheric, and minimalist wallpapers — plus matching extras for Ghostty, btop, Fastfetch, Neovim, the Omarchy 4 shell, icons and Steam.

## ✨ Features

- Warm, low-eye-strain color palette in `colors.toml`, derived from Catppuccin Mocha.
- Curated collection of bundled wallpapers (including an animated `.gif`).
- Ready to drop into `~/.config/omarchy/themes/`.
- **Ghostty** custom theme with the exact `colors.toml` palette (`extras/ghostty/`).
- **btop** theme (`btop.theme`), applied automatically when the theme is active.
- **Fastfetch** config with the Omarchy logo and the Hardware / Software / Age boxes in explicit Catppuccin Mocha colors (`extras/fastfetch/`).
- **Neovim / LazyVim** spec for `catppuccin/nvim` with the theme's palette and transparent backgrounds (`extras/nvim/`).
- **Omarchy 4 shell / menu** section overrides (`shell.*.toml`): blue → mauve gradient borders, blue-accented focus and selection, frosted menu and launcher cards.
- **Icons**: the palette carries all Omarchy icon roles, including `icon_mark`, so the built-in Arcade/Papercraft sets are drawn in Catppuccin Mocha colors.
- **Steam**: `steam.css`, a color-only theme for [Adwaita-for-Steam](https://github.com/tkashkin/Adwaita-for-Steam) 5.x (optional, one-time install).
- **Walker** 2.x: optional static launcher stylesheet (`extras/walker/`) for a separate Walker setup — not needed for the Omarchy 4 menu.

## 🖼️ Preview Gallery

<p align="center">
  <a href="preview.png"><img src="preview.png" alt="Full Catppuccin Mocha desktop on Omarchy with wallpaper, top bar, terminal, Neovim, btop and the Omarchy menu"></a><br>
  <sub><b>Full desktop</b> — <code>preview.png</code>, a 16:9 Omarchy desktop with Ghostty, Neovim, btop and the Omarchy menu open</sub>
</p>

<table width="100%">
<tr>
<td width="50%" valign="top"><img src="previews/ghostty.jpg" alt="Ghostty terminal using the Catppuccin Mocha custom theme"><br><sub><b>Ghostty</b> — custom theme, ANSI palette and prompt colors from <code>colors.toml</code></sub></td>
<td width="50%" valign="top"><img src="previews/fastfetch.jpg" alt="Fastfetch with the Omarchy logo in mauve and green, blue and yellow info boxes"><br><sub><b>Fastfetch</b> — Omarchy layout with the Catppuccin Mocha palette (mauve logo, green/blue/yellow sections)</sub></td>
</tr>
<tr>
<td width="50%" valign="top"><img src="previews/btop.jpg" alt="btop using the Catppuccin Mocha btop theme"><br><sub><b>btop</b> — theme colors with <code>theme_background = false</code> (transparent boxes)</sub></td>
<td width="50%" valign="top"><img src="previews/neovim.jpg" alt="Neovim with the Catppuccin Mocha plugin spec and transparent background"><br><sub><b>Neovim (LazyVim)</b> — <code>catppuccin-mocha</code> plugin spec with transparency</sub></td>
</tr>
<tr>
<td width="50%" valign="top"><img src="previews/menu.jpg" alt="Omarchy 4 menu with blue to mauve gradient border and accent-tinted selection"><br><sub><b>Omarchy 4 menu</b> — <code>shell.*.toml</code> overrides, rendered in the Quickshell shell</sub></td>
<td width="50%" valign="top"><img src="previews/icons-arcade.png" width="280" alt="The built-in Arcade icon set drawn in Catppuccin Mocha colors"><br><sub><b>Arcade icons</b> — built-in set recolored from <code>colors.toml</code> (<code>icon_mark = #c6a0f6</code>)</sub></td>
</tr>
</table>

<sub>Captured on Omarchy 4.6.3 with the theme's <code>backgrounds/dark-waves.jpg</code> on a separate headless Wayland session. The window shots use slightly translucent terminals (Ghostty <code>background-opacity</code> 0.92 / 0.78) and btop's <code>theme_background = false</code> to show the wallpaper; the files in this repo do not force those opacity options. No tokens or private windows are visible.</sub>

## 📦 Installation

This is the public repository [`itsVoid-TV/omarchy-catppuccin-mocha-theme`](https://github.com/itsVoid-TV/omarchy-catppuccin-mocha-theme), listed on the [Omarchy Theme Marketplace](https://themes.omarchy.org/themes/catppuccin-mocha). Omarchy derives the install name `catppuccin-mocha` from the repository name, so the canonical folder is `~/.config/omarchy/themes/catppuccin-mocha` and the theme appears as **Catppuccin Mocha**. The commands below use that folder — set it once for copy-paste:

```bash
THEME="$HOME/.config/omarchy/themes/catppuccin-mocha"
```

### Option 1: `omarchy theme install` (recommended)

```bash
omarchy theme install https://github.com/itsVoid-TV/omarchy-catppuccin-mocha-theme.git
```

Omarchy clones the repository to `~/.config/omarchy/themes/catppuccin-mocha` and applies it immediately. Subfolders such as `extras/` stay in the theme directory; top-level `.lua` files, terminal configs, `vscode.json` and symlinks are dropped by Omarchy when staging a repository theme (this repo has none of those at the root).

### Option 2: Clone directly or with GitHub CLI

```bash
git clone https://github.com/itsVoid-TV/omarchy-catppuccin-mocha-theme.git ~/.config/omarchy/themes/catppuccin-mocha
# or
gh repo clone itsVoid-TV/omarchy-catppuccin-mocha-theme ~/.config/omarchy/themes/catppuccin-mocha
```

### Option 3: Marketplace

The theme is listed on the [Omarchy Theme Marketplace](https://themes.omarchy.org/themes/catppuccin-mocha) (also available inside Omarchy through the [Theme Marketplace plugin](https://plugins.omarchy.org/plugin.html?id=tahayvr.theme-marketplace)). The marketplace installs the repo with the same `omarchy theme install https://github.com/itsVoid-TV/omarchy-catppuccin-mocha-theme` command as Option 1; managed or sparse marketplace copies may stage only the palette, wallpapers, `README.md`, `LICENSE` and `preview.png`. If `extras/` is not present in your installation and you want the optional extras, use the `omarchy theme install` command or clone the repository as above.

> **Existing local checkouts:** an older folder named `Catpuccin-Mocca` (shown as **Catpuccin Mocca**) still works exactly the same — just point `THEME` at that folder and pick that name when switching themes.

After cloning or pulling updates, apply or refresh the theme:

```bash
omarchy theme set catppuccin-mocha
# or, if it is already active and you only pulled changes:
omarchy theme refresh
```

## 🚀 Usage

1. Open the Omarchy menu: `SUPER + SPACE`.
2. Go to **Appearance → Theme** and pick **Catppuccin Mocha** (or run `omarchy theme set catppuccin-mocha`).
3. **Appearance → Background** (also `SUPER + CTRL + SPACE`) cycles through the wallpapers of the active theme. The direct theme menu is `SUPER + CTRL + T`.

Omarchy 4 generates the app configs (terminals, Hyprland, VS Code, shell, btop, …) from `colors.toml` when the theme is applied. `btop.theme` and the `shell.*.toml` section overrides in this repo are picked up automatically; everything under `extras/` and `steam.css` has to be installed once as described below. Omarchy never executes code from a theme repository — `extras/` is a folder of optional configs for you to copy, not an auto-applied hook.

## 🧩 Components

### Fastfetch

`extras/fastfetch/config.jsonc` themes the Omarchy Fastfetch layout: the Omarchy logo from `~/.config/omarchy/branding/about.txt` in Catppuccin mauve (`#c6a0f6`), boxes with `#5c637a` borders, and section keys in green (`#a6da95`, Hardware), blue (`#89b4fa`, Software) and yellow (`#f9e2af`, Age / Uptime / Update). The module layout and Omarchy commands mirror the stock `/etc/fastfetch/config.jsonc`, so every line keeps working.

```bash
# Try it without touching any config:
fastfetch -c "$THEME/extras/fastfetch/config.jsonc"

# Make it your default Fastfetch config:
mkdir -p ~/.config/fastfetch
cp "$THEME/extras/fastfetch/config.jsonc" ~/.config/fastfetch/config.jsonc
```

Remove `~/.config/fastfetch/config.jsonc` to fall back to the system default. Omarchy 4.6.3 does not generate a Fastfetch template itself (Fastfetch reads `/etc/fastfetch/config.jsonc` unless a user config exists), so there is no automatic theme hook. The hex colors are therefore static: they mirror `colors.toml`, but do not update when you switch Omarchy themes. Requires Omarchy (the modules call `omarchy-version`, `omarchy-branding-about-cpu`, …); written for Fastfetch 2.72.0 as shipped with Omarchy 4.6.3.

### Ghostty

`extras/ghostty/themes/catppuccin-mocha-omarchy` is a self-contained Ghostty theme with background, foreground, cursor, selection and the 16 ANSI colors from `colors.toml`.

```bash
mkdir -p ~/.config/ghostty/themes
cp "$THEME/extras/ghostty/themes/catppuccin-mocha-omarchy" ~/.config/ghostty/themes/
```

Omarchy loads its generated palette near the top of `~/.config/ghostty/config` with a `config-file = ?"~/.local/state/omarchy/current/theme/ghostty.conf"` line. To pin this theme, append the line from `extras/ghostty/ghostty.conf.snippet` at the **end** of `~/.config/ghostty/config`:

```ini
config-file = ?"~/.config/ghostty/themes/catppuccin-mocha-omarchy"
```

A later `config-file` overrides the earlier colors completely, so Ghostty keeps the Catppuccin Mocha palette even if another Omarchy theme is selected later (remove the line to follow theme switching again). Validate with `ghostty +validate-config`.

For a standalone Ghostty setup without Omarchy's generated config, copy the theme file as above and set `theme = "catppuccin-mocha-omarchy"` in `~/.config/ghostty/config` instead.

### btop

`btop.theme` sits at the top level of the theme. Omarchy stages it as `~/.local/state/omarchy/current/theme/btop.theme`, which `~/.config/btop/themes/current.theme` points at, and btop uses it with the default `color_theme = "current"`. No manual step is needed; after pulling changes run `omarchy theme refresh` (or re-apply the theme).

For a standalone btop installation:

```bash
mkdir -p ~/.config/btop/themes
cp "$THEME/btop.theme" ~/.config/btop/themes/catppuccin-mocha.theme
# then set in ~/.config/btop/btop.conf:
#   color_theme = "catppuccin-mocha"
```

The theme sets a Mocha main background. To let btop draw on the terminal background (and show Ghostty's transparency or wallpaper, as in the preview), set `theme_background = false` in `~/.config/btop/btop.conf`.

### Neovim (Catppuccin Mocha + transparency)

`extras/nvim/lua/plugins/catppuccin-mocha.lua` is a LazyVim/`lazy.nvim` plugin spec for [`catppuccin/nvim`](https://github.com/catppuccin/nvim):

- forces the `mocha` flavour and overrides its colors with the values from `colors.toml`,
- enables built-in transparency (`transparent_background = true`, transparent floats, terminal colors) — no extra transparency plugin,
- sources Omarchy's `plugin/after/transparency.lua` after applying the colorscheme,
- re-applies Catppuccin after Omarchy's theme-hotreload `LazyReload` event, so the pinned colorscheme stays active.

```bash
cp "$THEME/extras/nvim/lua/plugins/catppuccin-mocha.lua" ~/.config/nvim/lua/plugins/
# restart Neovim; lazy.nvim installs catppuccin/nvim on first start
```

Omarchy 4 does not stage `*.lua` files from a cloned theme repository; the active editor theme is regenerated as `~/.config/nvim/lua/plugins/theme.lua` (by default `aether.nvim` from `colors.toml`). That is why this extra lives in your Neovim config. Remove the file again to fall back to Omarchy's generated theme.

> The spec pins the Mocha palette, so Neovim stays Mocha even if you switch Omarchy to another theme. Delete the plugin file when you want Neovim to follow other Omarchy themes again.

### Omarchy 4 menu, bar and launcher (`shell.*.toml`)

Omarchy 4's menu and bar are the Quickshell overlay `omarchy.menu` (`SUPER + SPACE`). Its colors come from a generated `shell.toml`; this repo ships section overrides that Omarchy merges into that file during `omarchy theme set` / `omarchy theme refresh`:

| File | Section | Effect |
| --- | --- | --- |
| `shell.hyprland.toml` | `[hyprland]` | `active-border = "#89b4fa #c6a0f6 45deg"` (blue → mauve gradient) and matching foreground; reused by menu, launcher, popups, notifications and other shell surfaces |
| `shell.menu.toml` | `[menu]` | Base card `#1e1e2e` at 0.97 alpha, crust scrim (`#11111b`, 0.55), selection tinted with the Catppuccin blue accent (background 0.18, border 0.6, accent text) |
| `shell.launcher.toml` | `[launcher]` | Same tokens as the menu with a slightly more translucent card (0.94 alpha) |
| `shell.controls.toml` | `[controls]` | Blue hover/focus/selected borders with subtle fills for buttons, dropdowns, tabs and list rows |

After a fresh clone or a pull, run `omarchy theme refresh` so the sections are merged into `~/.local/state/omarchy/current/theme/shell.toml`; the shell reloads with the theme. To tweak individual keys for your machine, set them in `~/.config/omarchy/shell.toml` — those user values win over the theme's.

### Icons

Omarchy 4 separates **icon shapes** from **theme colors**: an icon set supplies SVG templates (`<App>.svg.tpl`) and Omarchy colors them with the active theme's palette on every theme switch. The templates read roles such as `{{ icon_main }}`, `{{ icon_body }}` and `{{ icon_mark }}`.

`colors.toml` defines all of these roles, including `icon_mark = "#c6a0f6"` (Catppuccin mauve) for accent details. The built-in sets therefore already render in the theme's palette — the preview above shows **Arcade** drawn with this theme's colors. No separate icon set is bundled here, because Omarchy's three built-in sets (`arcade`, `papercraft`, `original`) are recolored automatically.

```bash
omarchy icons list
omarchy icons set arcade      # or: papercraft, original
omarchy icons current
```

The same switch is available in the menu under **Appearance → Icons**. To regenerate the icon sheet in this theme's colors:

```bash
omarchy-icons-preview /usr/share/omarchy/icons/arcade /tmp/icons-arcade.png "$THEME"
```

The committed `previews/icons-arcade.png` is that 2560×1440 sheet cropped to the icon grid.

- **Own icon set (optional):** create a directory of `<App>.svg.tpl` files and install it from a git repository with `omarchy icons install <git-url>` (cloned to `~/.config/omarchy/icons/<name>/`, no root needed). A user set with the same name as a built-in set overlays it file by file. Community reference: [`kvorschk/omarchy-arrakis-icons`](https://github.com/kvorschk/omarchy-arrakis-icons) (GPL-2.0).
- **GTK/Papirus alternative (optional, needs root):** install `papirus-icon-theme` (Arch `extra`) and the AUR package `papirus-folders-catppuccin-git`, then run `papirus-folders -C cat-mocha-blue --theme Papirus-Dark`. This only affects apps that use GTK icon themes; Omarchy's own icon system is independent of it.

### Walker (optional, not part of Omarchy 4's menu)

Omarchy 4.6.3 no longer uses Walker: the menu is the Quickshell overlay `omarchy.menu` on `SUPER + SPACE`, already themed by this repository through `colors.toml` and `shell.*.toml`. Nothing here needs Walker to be installed.

For users who want Walker 2.x as a **separate** launcher next to the Omarchy menu, `extras/walker/themes/catppuccin-mocha/` contains a static GTK4 `style.css` using the palette from `colors.toml`, plus a setup guide in [`extras/walker/README.md`](extras/walker/README.md). Keep in mind:

- `walker` is in the `omarchy` repository (`omarchy pkg add walker`), but its backend **Elephant** is only in the AUR (`elephant`, `elephant-desktopapplications`, `elephant-providerlist`).
- Omarchy retired Walker with the Quattro upgrade; `omarchy-upgrade-to-quattro` removes Walker/Elephant packages and services.
- The stylesheet is static (Walker does not read Omarchy palettes) and was not live-tested here because Walker and Elephant are not installed on Omarchy 4.6.3 by default.
- `SUPER + SPACE` stays reserved for the Omarchy menu; the guide uses `SUPER + D` as an example keybind.

### Steam (`steam.css`)

`steam.css` is a color-only theme for [Adwaita-for-Steam](https://github.com/tkashkin/Adwaita-for-Steam) 5.x: it sets Adwaita color variables (window, view, header, sidebar, popover, accent swatches, status colors, …) from `colors.toml` and never changes sizes or layout. Omarchy 4 stages the file into the theme directory but does not inject it into Steam, so it has to be passed to the Adwaita-for-Steam installer once:

```bash
git clone https://github.com/tkashkin/Adwaita-for-Steam ~/.local/share/Adwaita-for-Steam
cd ~/.local/share/Adwaita-for-Steam
./install.py --color-theme catppuccin-mocha --color-scheme dark \
  --custom-css "$THEME/steam.css"
```

Then restart Steam completely. Notes:

- `--custom-css` copies `steam.css` into the skin as `custom.css`. Adwaita-for-Steam 5.0 imports `custom.css` **before** the bundled color theme, and both declare `!important` variables on `:root`. `steam.css` therefore uses the higher-specificity `:root:root` selector, so its values from `colors.toml` win over the built-in palette.
- `--color-theme catppuccin-mocha` is Adwaita-for-Steam's built-in Mocha palette and acts as a fallback for any variable not overridden by `steam.css`. Using only the built-in theme (`./install.py -c catppuccin-mocha`) works as well but is not tied to this repository's palette.
- Add `--target flatpak` or `--target snap` if your Steam runs as Flatpak/Snap; run `./install.py -l` to list bundled color themes and extras. Uninstall with `./install.py -u` (plus the same `--target` if needed).
- The stylesheet was checked for balanced syntax and variable coverage against Adwaita-for-Steam 5.0, but it has not been visually verified in a running Steam client here.
- Other injectors such as Millennium or SFP are not covered by these instructions.

### Which files are applied automatically?

| Component | Files | Automatic with `omarchy theme set`? |
| --- | --- | --- |
| Palette, wallpapers, generated app themes | `colors.toml`, `backgrounds/` | Yes |
| btop | `btop.theme` | Yes (staged as `current/theme/btop.theme`) |
| Menu / bar / launcher / controls | `shell.*.toml` | Yes (merged into the generated `shell.toml`) |
| Icon colors | `colors.toml` (`icon_mark`, icon roles) | Yes (built-in icon sets are recolored) |
| Fastfetch | `extras/fastfetch/` | No — run with `fastfetch -c` or copy to `~/.config/fastfetch/config.jsonc` |
| Ghostty | `extras/ghostty/` | No — copy theme file and add the `config-file` line |
| Neovim | `extras/nvim/` | No — copy the Lua spec into `~/.config/nvim/lua/plugins/` |
| Steam | `steam.css` | No — pass it to Adwaita-for-Steam's `install.py --custom-css` |
| Walker | `extras/walker/` | No — optional separate launcher |

`omarchy theme install` and `git clone` keep `extras/` beside the staged theme files, so you can copy from `$THEME/extras/` directly; Omarchy itself only stages those files and never runs them.

## 🖼️ Wallpapers

All wallpapers in this theme are sourced from [SleepyCatHey/CozyPixels](https://github.com/SleepyCatHey/CozyPixels) — huge thanks to him!

<!-- GALLERY:START -->
<p align="center"><strong>Click any preview to open the full-size wallpaper.</strong></p>

<table width="100%">
<tr><td><a href="backgrounds/artificial-valley.jpg"><img src="backgrounds/artificial-valley.jpg" width="100%" alt="artificial-valley"></a></td><td><a href="backgrounds/bars.jpg"><img src="backgrounds/bars.jpg" width="100%" alt="bars"></a></td><td><a href="backgrounds/basement.jpg"><img src="backgrounds/basement.jpg" width="100%" alt="basement"></a></td><td><a href="backgrounds/car-wreck.webp"><img src="backgrounds/car-wreck.webp" width="100%" alt="car-wreck"></a></td></tr>
<tr><td><a href="backgrounds/clouds-5.jpg"><img src="backgrounds/clouds-5.jpg" width="100%" alt="clouds-5"></a></td><td><a href="backgrounds/clouds.webp"><img src="backgrounds/clouds.webp" width="100%" alt="clouds"></a></td><td><a href="backgrounds/cool.jpg"><img src="backgrounds/cool.jpg" width="100%" alt="cool"></a></td><td><a href="backgrounds/cottages-river.webp"><img src="backgrounds/cottages-river.webp" width="100%" alt="cottages-river"></a></td></tr>
<tr><td><a href="backgrounds/dark-waves.jpg"><img src="backgrounds/dark-waves.jpg" width="100%" alt="dark-waves"></a></td><td><a href="backgrounds/disco.webp"><img src="backgrounds/disco.webp" width="100%" alt="disco"></a></td><td><a href="backgrounds/droplets.webp"><img src="backgrounds/droplets.webp" width="100%" alt="droplets"></a></td><td><a href="backgrounds/eclipse.jpg"><img src="backgrounds/eclipse.jpg" width="100%" alt="eclipse"></a></td></tr>
<tr><td><a href="backgrounds/excalibur-lake.jpg"><img src="backgrounds/excalibur-lake.jpg" width="100%" alt="excalibur-lake"></a></td><td><a href="backgrounds/fireplace.gif"><img src="backgrounds/fireplace.gif" width="100%" alt="fireplace"></a></td><td><a href="backgrounds/flying-comets-clouds.jpg"><img src="backgrounds/flying-comets-clouds.jpg" width="100%" alt="flying-comets-clouds"></a></td><td><a href="backgrounds/keyboard.webp"><img src="backgrounds/keyboard.webp" width="100%" alt="keyboard"></a></td></tr>
<tr><td><a href="backgrounds/lantern-light-room.webp"><img src="backgrounds/lantern-light-room.webp" width="100%" alt="lantern-light-room"></a></td><td><a href="backgrounds/minimalist-black-hole.png"><img src="backgrounds/minimalist-black-hole.png" width="100%" alt="minimalist-black-hole"></a></td><td><a href="backgrounds/pixel-planet.png"><img src="backgrounds/pixel-planet.png" width="100%" alt="pixel-planet"></a></td><td><a href="backgrounds/puffy-stars.jpg"><img src="backgrounds/puffy-stars.jpg" width="100%" alt="puffy-stars"></a></td></tr>
<tr><td><a href="backgrounds/sakura-aura.jpg"><img src="backgrounds/sakura-aura.jpg" width="100%" alt="sakura-aura"></a></td><td><a href="backgrounds/sushi.jpg"><img src="backgrounds/sushi.jpg" width="100%" alt="sushi"></a></td><td><a href="backgrounds/swirls.jpg"><img src="backgrounds/swirls.jpg" width="100%" alt="swirls"></a></td><td><a href="backgrounds/tree.jpg"><img src="backgrounds/tree.jpg" width="100%" alt="tree"></a></td></tr>
<tr><td><a href="backgrounds/voyager-10.jpg"><img src="backgrounds/voyager-10.jpg" width="100%" alt="voyager-10"></a></td><td></td><td></td><td></td></tr>
</table>
<!-- GALLERY:END -->

## 🙏 Credits

- **Wallpapers:** [SleepyCatHey/CozyPixels](https://github.com/SleepyCatHey/CozyPixels)
- **Color Palette Inspiration:** [Catppuccin](https://github.com/catppuccin/catppuccin) (MIT)
- **Omarchy:** [omacom/omarchy](https://github.com/omacom/omarchy) (MIT) — theme templates, shell section overrides, built-in icon sets `arcade`, `papercraft` and `original`
- **Adwaita-for-Steam:** [tkashkin/Adwaita-for-Steam](https://github.com/tkashkin/Adwaita-for-Steam) (MIT, version 5.x) — `steam.css` uses its color variable names and loads through its `--custom-css` option
- **catppuccin.nvim:** [catppuccin/nvim](https://github.com/catppuccin/nvim) (MIT) — Neovim colorscheme used by `extras/nvim/`
- **Walker:** [abenz1267/walker](https://github.com/abenz1267/walker) (GPL-3.0) — `extras/walker/themes/catppuccin-mocha/style.css` is a Catppuccin Mocha adaptation of Walker's default theme stylesheet and is licensed GPL-3.0-or-later

## 📰 License

- **Theme code, palette, configuration and documentation**: MIT License — see [`LICENSE`](LICENSE). Copyright (c) 2026 itsVoid-TV.
- **Wallpapers** (`backgrounds/`): sourced from [SleepyCatHey/CozyPixels](https://github.com/SleepyCatHey/CozyPixels), MIT License, Copyright (c) 2025 Sam! — the full notice is in [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md) and repeated below. Some wallpapers were recompressed to WebP for this theme; the artwork itself is unchanged in spirit and credit stays with the original authors.
- **Walker stylesheet** (`extras/walker/themes/catppuccin-mocha/style.css`): GPL-3.0-or-later, as it is a Catppuccin Mocha adaptation of Walker's default theme stylesheet.

<details>
<summary><b>Third-party license texts</b> (also in <code>THIRD_PARTY_NOTICES.md</code>)</summary>

**Wallpapers — MIT License, Copyright (c) 2025 Sam!**

```text
Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

**Walker stylesheet — GPL-3.0-or-later:** `extras/walker/themes/catppuccin-mocha/style.css` is a Catppuccin Mocha adaptation of Walker's default theme stylesheet and is licensed under the GNU General Public License v3.0 or later, not the MIT License above.

</details>

If you own artwork in this repository and would like it removed or credited differently:
1. Create an issue with proof of ownership.
2. Specify whether you would like it removed or credited.

Thanks again to all the amazing artists out there — you mean the world to us wallpaper enthusiasts.
