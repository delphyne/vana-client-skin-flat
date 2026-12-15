#!/usr/bin/env python3
"""Checks theme.toml as the client reads it (crates/vana-client/src/client/modern/theme.rs ThemeFile::checked):
colours "#rrggbb" or "#rrggbbaa", the style keys' known values, sizes in range, and every sprite's PNG there and
at the pack's proportions (a theme's sprite keeps the pack's logical size and insets)."""
import re
import struct
import sys
import tomllib
from pathlib import Path

FRAMES = {"pack", "hairline", "gilt", "corners", "shadow", "neon", "retail"}
ROWS = {"framed", "hairline", "soft", "gilt", "bevel", "neon", "retail"}
STYLE = {
    "frame": FRAMES, "rows": ROWS, "tabs": {"raised", "underline"}, "controls": {"pack", "neon", "retail"},
    "gauges": {"pack", "neon"},
}
NUMS = {"radius": (0, 24), "glow": (0, 2), "border": (0, 4), "anim": (0, 4), "window": (1, 8)}
# The pack sprites' logical sizes (assets/modern/manifest.json) this theme replaces.
PACK = {"gauges": (192, 24), "controls/button": (160, 40), "controls/input": (256, 36), "controls/checkbox": (24, 24)}


def png_size(p: Path):
    b = p.read_bytes()[:24]
    if b[:8] != b"\x89PNG\r\n\x1a\n":
        return None
    return struct.unpack(">II", b[16:24])


def main(path: str) -> int:
    root = Path(path).parent
    t = tomllib.loads(Path(path).read_text())
    bad = []
    for k, v in t.get("palette", {}).items():
        if not re.fullmatch(r"#[0-9a-fA-F]{6}([0-9a-fA-F]{2})?", v):
            bad.append(f"palette.{k} = {v!r}: not #rrggbb or #rrggbbaa")
    for k, v in t.get("style", {}).items():
        if k in STYLE and v not in STYLE[k]:
            bad.append(f"style.{k} = {v!r}: one of {sorted(STYLE[k])}")
        elif k in NUMS and not NUMS[k][0] <= v <= NUMS[k][1]:
            bad.append(f"style.{k} = {v}: {NUMS[k][0]} .. {NUMS[k][1]}")
        elif k not in STYLE and k not in NUMS:
            bad.append(f"style.{k}: not a style key")
    for k, v in t.get("sprites", {}).items():
        f = root / v
        size = png_size(f) if f.is_file() else None
        if size is None:
            bad.append(f"sprites.{k}: {v} is not a PNG here")
            continue
        want = next((s for p, s in PACK.items() if k.startswith(p)), None)
        if want and abs(size[0] / size[1] - want[0] / want[1]) > 0.01:
            bad.append(f"sprites.{k}: {v} is {size[0]} x {size[1]}, not the pack's {want[0]} x {want[1]} shape")
    for b in bad:
        print(f"{path}: {b}", file=sys.stderr)
    if not bad:
        print(f"{path}: {len(t.get('palette', {}))} colours, {len(t.get('sprites', {}))} sprites ok")
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1] if len(sys.argv) > 1 else "theme.toml"))
