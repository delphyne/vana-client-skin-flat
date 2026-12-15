# Flat, a theme for vana-client

A theme for [vana-client](https://github.com/lenonk/vana-client)'s modern interface. The windows and HUD panels
become flat navy plates with a thin bronze line and gently rounded corners, the bars become pills, buttons and text
fields lose their ornament, and the tabs become labels with a rule under the open one.

It is a look and nothing else: colours, the frame, row and tab styles, and the bars' and controls' art. It changes
no text size, no row height and no layout, reads nothing from the game and sends nothing.

It was drawn for a phone (the design board "vana-client phone UI (iPhone Duo)"). For a phone, switch on the Mobile
Skin mod as well: it sets the sizes, the touch spacing and where the panels stand, over whichever theme is picked.

## What it needs

A vana-client with themes (Settings > Interface > Theme; upstream since 2026-12-15). Its underlined tabs
(`[style] tabs`) are on the fork's `theme-tabs` branch; a client without them says so once in the chat log and
draws its own tabs.

## Installing

```
make install
```

links this folder into the client's themes folder as `Flat` (`~/Library/Application Support/vana-client/themes`
on macOS, `~/.local/share/vana-client/themes` on Linux). Then, in the client: Settings > Interface > Theme, pick
Flat. `make uninstall` removes the link. An edit to `theme.toml` or a PNG shows within a second.

## Changing the look

- The colours, styles and the replaced sprites are in `theme.toml` ([the theme format](https://github.com/lenonk/vana-client/blob/master/docs/modern-ui-themes.md)).
- The sprites in `art/` are drawn by `tools/make_art.py` (the standard library only); change a colour there and run
  `make art`. The PNGs are committed, so the theme has no build step. Each is drawn at twice the pack sprite's
  logical size, and keeps the pack's nine-slice insets.
- `make check` reads `theme.toml` as the client does (`tools/check_theme.py`).
- `make shot` draws the interface in this theme without the game, into `build/shots/`.

## What changed from the Flat Skin mod

Until 2026-12-15 this was a Lua mod (Flat Skin) setting the look through `ui.skin`. The client's themes now carry a
look, so it is a theme. Its Plate Opacity setting is gone: Settings' Panel Opacity does it for every theme. A
tooltip's slightly darker fill is gone too: a theme colours the windows' fill, not one frame's.

## Not seen

Not seen in a running client as a theme.

## Licence

BSD 3-clause; see `LICENSE`.
