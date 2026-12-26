# Walker theme (optional — not part of Omarchy 4's menu)

Omarchy **4.6.3 does not use Walker**. Its menu is the Quickshell overlay
`omarchy.menu` on `SUPER + SPACE`, and this repository already themes it with
`shell.*.toml` plus `colors.toml` — no Walker installation is needed for that.

Walker 2.x still works as a **separate, optional launcher** next to the
Omarchy menu, which is what this folder is for:

- `walker` is in the `omarchy` repository (`omarchy pkg add walker`).
- Walker needs the **Elephant** backend, which is only available from the AUR
  (`elephant`, `elephant-desktopapplications`, `elephant-providerlist`, or
  `elephant-all`). Elephant upstream marks development as on hold.
- Omarchy retired Walker in the Quattro upgrade (`omarchy-upgrade-to-quattro`
  removes Walker/Elephant packages and services), so an upgrade may undo the
  installation.
- The theme below is a static GTK4 stylesheet: it matches `colors.toml` but
  does not follow later Omarchy theme switches automatically.

## Install

```bash
# 1. Packages (omarchy repo + AUR)
omarchy pkg add walker
omarchy pkg aur add elephant elephant-desktopapplications elephant-providerlist
elephant service enable
systemctl --user start elephant.service

# 2. Copy the theme directory
mkdir -p ~/.config/walker/themes
cp -r extras/walker/themes/catppuccin-mocha ~/.config/walker/themes/

# 3. Try it
walker -t catppuccin-mocha
```

To make it permanent, set the theme in `~/.config/walker/config.toml`
(create it if missing):

```toml
theme = "catppuccin-mocha"
```

Optional Hyprland keybind in `~/.config/hypr/bindings.lua` (`SUPER + SPACE` is
reserved for the Omarchy menu; `SUPER + D` was free on Omarchy 4.6.3 — check
your own bindings first):

```lua
o.bind("SUPER + D", "Walker launcher", "walker")
```

## Notes

- Only `style.css` is shipped; Walker inherits the default layout, keybinds
  and previews from its built-in `default` theme.
- This extra was written against Walker 2.17's theme structure but was not
  live-tested here because Walker and Elephant are not installed on Omarchy
  4.6.3 by default.
- `style.css` is adapted from Walker's default theme stylesheet and is
  therefore licensed GPL-3.0-or-later, like Walker itself
  ([abenz1267/walker](https://github.com/abenz1267/walker), GPL-3.0).
