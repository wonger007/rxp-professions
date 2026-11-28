#!/usr/bin/env python3
"""Generate RXPGuides_ForeverProfessions Lua guide files from guides/**/*.txt."""

from __future__ import annotations

import pathlib

ROOT = pathlib.Path(__file__).resolve().parent.parent
GUIDES_DIR = ROOT / "guides"
ADDON_DIR = ROOT / "RXPGuides_ForeverProfessions"


def render_faction_lua(faction: str, folder: str) -> str:
    files = sorted((GUIDES_DIR / folder).glob("*.txt"))
    lines = [
        f"-- Auto-generated from guides/{folder}/*.txt by scripts/build_plugin.py",
        "-- Do not edit directly; edit the .txt sources and re-run scripts/build_plugin.py.",
        "",
        f'if UnitFactionGroup("player") ~= "{faction}" then return end',
        'if not RXPGuides or not RXPGuides.RegisterGuide then return end',
        "",
    ]
    for path in files:
        body = path.read_text(encoding="utf-8").strip()
        if "]]" in body:
            raise ValueError(f"{path} contains ']]', which breaks Lua long-bracket strings")
        lines.append(f"-- Source: guides/{folder}/{path.name}")
        lines.append("RXPGuides.RegisterGuide([[")
        lines.append(body)
        lines.append("]])")
        lines.append("")
    return "\n".join(lines)


def main() -> int:
    ADDON_DIR.mkdir(parents=True, exist_ok=True)
    targets = [
        ("Horde", "horde", ADDON_DIR / "Guides_Horde.lua"),
        ("Alliance", "alliance", ADDON_DIR / "Guides_Alliance.lua"),
    ]
    for faction, folder, out_path in targets:
        content = render_faction_lua(faction, folder)
        out_path.write_text(content, encoding="utf-8")
        print(f"Wrote {out_path.relative_to(ROOT)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
