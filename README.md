# Flat Skin for vana-client

> **Needs the fork: this mod does not work with upstream vana-client.** It uses skin calls that [lenonk/vana-client](https://github.com/lenonk/vana-client)
> does not have yet. They are in the fork [delphyne/vana-client](https://github.com/delphyne/vana-client), on its `integration` branch. On an upstream client the mod
> loads, writes one warning to the client's log and changes nothing. See "What it needs".

A look for [vana-client](https://github.com/lenonk/vana-client)'s modern interface. The windows and HUD panels
become flat navy plates with a thin bronze line and gently rounded corners, the bars become pills, buttons and text
fields lose their ornament, and the chat window's tabs become labels with a rule under the open one.

It is a look and nothing else: borders, fills, colours and the bars' and controls' art. It changes no text size, no
row height and no layout, reads nothing from the game and sends nothing. Unloading it gives the client's own look
back.

It was drawn for a phone (the design board "vana-client phone UI (iPhone Duo)") and split out of the Mobile Skin
on 2026-12-10. For a phone, switch on the Mobile Skin as well: that one sets the sizes, the touch spacing and where
the panels stand, and any look goes with it (this one, the Vana'diel Skin, or the client's own).

## What it needs

Skin calls that upstream vana-client does not have yet: `ui.skin.style`, `ui.skin.metric` and the `slice` field of
`ui.skin.sprite`. They are on branches of the fork `delphyne/vana-client` and in its `integration` and `ios`
branches. On a client without them the mod changes nothing and writes one warning to the client's log.

## Installing

```
make install
```

links this folder into the client's mods folder as `skin-flat`. Then, in the client: Config > Settings > Mods,
switch on Flat Skin and allow its one permission (`ui.native`, which is what lets a mod change the interface's
look). `make uninstall` removes the link.

## Settings

| Setting | Default | What it does |
| --- | --- | --- |
| Plate Opacity | 88% | How solid the plates are. The client's own Panel Opacity still applies over it. |

## Changing the look

- The colours and the list of replaced sprites are in `lib/look.lua`.
- The sprites in `art/` are drawn by `tools/make_art.py` (the standard library only); change a colour there and run
  `make art`. The PNGs are committed, so the mod has no build step.
- `make shot` draws the interface in this look without the game, into `build/shots/`. It needs a vana-client built
  from a branch with `modern-shot --skin` (`make shot VANA_CLIENT=/path/to/vana-client`).

## Not done, and not seen

- Not seen in a running client as its own mod. As part of the Mobile Skin this look ran on the phone on 2026-12-08.
- Icons (jobs, status effects, menu icons) and the typefaces are the client's own.

## Licence

BSD 3-clause; see `LICENSE`.
