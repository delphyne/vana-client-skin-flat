# Working in this repo

- The repo root is a vana-client theme folder (`theme.toml` and `art/`). `make install` links it into the
  client's themes folder as `Flat`, so an edit is live in game within a second (the client reads a theme's files
  again when they change).
- `make check` before handing over: `tools/check_theme.py` reads `theme.toml` as the client's `ThemeFile::checked`
  does (colours, style values, ranges) and checks every sprite's PNG is there at the pack's shape.
- `art/` is generated: change `tools/make_art.py` and run `make art`, never edit a PNG by hand. A sprite added there
  must be named in `theme.toml`'s `[sprites]`. Sprites are drawn at twice their logical size and keep the pack's
  nine-slice insets (a theme cannot give its own).
- The format is vana-client's `docs/modern-ui-themes.md`; the workspace handoff
  `../vana-client-workspace/handoffs/2026-12-15-upstream-themes.md` tracks what is upstream.
- This is a look only (colours, styles, art). Sizes of text and rows, touch spacing and where panels stand belong
  to `../vana-client-skin-mobile` (a layout mod over any theme); do not add them here (the user, 2026-12-10).
- The look's source is the design board (the workspace's `handoffs/2026-12-07-phone-ui.md` has its link). When the
  board and this theme differ, the user decides which is right.
- Not seen in a running client as a theme. Say so until the user has.
- The client logs to `vana-client.log` in its data folder; a theme's problems are also said in the chat log.
