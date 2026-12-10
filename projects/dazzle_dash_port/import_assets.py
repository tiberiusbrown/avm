"""Convert the original ABC platformer assets to AVM program-space data."""

import argparse
import re
import struct
import sys
from pathlib import Path

from PIL import Image, ImageFont

PROJECT = Path(__file__).resolve().parent
sys.path.insert(0, str(PROJECT.parents[1]))
from tools.avm_music import compile_source


def byte_array(name, data, *, public=False, columns=16):
    linkage = "" if public else "static "
    lines = [
        f"    {', '.join(f'0x{b:02x}' for b in data[i:i + columns])},"
        for i in range(0, len(data), columns)
    ]
    return f"{linkage}const AVM_PROGMEM uint8_t {name}[] = {{\n" + "\n".join(lines) + "\n};\n"


def sprite(path, size, masked):
    with Image.open(path) as image:
        image = image.convert("RGBA")
    w, h = size or image.size
    if image.width % w or image.height % h:
        raise ValueError(f"sprite sheet dimensions are incompatible with {size}: {path}")
    pixels = image.load()
    data = bytearray([w, h])
    for top in range(0, image.height, h):
        for left in range(0, image.width, w):
            for page in range(0, h, 8):
                for x in range(w):
                    bitmap = mask = 0
                    for bit in range(min(8, h - page)):
                        color, _, _, alpha = pixels[left + x, top + page + bit]
                        if alpha >= 128:
                            mask |= 1 << bit
                            if color >= 128:
                                bitmap |= 1 << bit
                    data.append(bitmap)
                    if masked:
                        data.append(mask)
    return data


def score_font(path):
    # ABC scales the font so its OS/2 typographic ascent is nine pixels.
    ttf = path.read_bytes()
    table_count = struct.unpack_from(">H", ttf, 4)[0]
    tables = {
        tag: offset for tag, _, offset, _ in
        struct.iter_unpack(">4sIII", ttf[12:12 + 16 * table_count])
    }
    units = struct.unpack_from(">H", ttf, tables[b"head"] + 18)[0]
    ascent, descent, gap = struct.unpack_from(">hhh", ttf, tables[b"OS/2"] + 68)
    scale = 16
    font = ImageFont.truetype(path, round(9 * units * scale / ascent))
    first, last = ord("."), ord("9")
    count = last - first + 1
    glyphs, images = bytearray(), bytearray()
    for char in map(chr, range(first, last + 1)):
        mask, (left, top) = font.getmask2(char, anchor="ls")
        if char == "/":
            glyphs.extend([0] * 7)
            continue
        x, y = left // scale, top // scale
        w = (left + mask.size[0] + scale - 1) // scale - x
        h = (top + mask.size[1] + scale - 1) // scale - y
        image = Image.new("L", (w * scale, h * scale))
        image.paste(Image.frombytes("L", mask.size, bytes(mask)), (left % scale, top % scale))
        pixels = image.resize((w, h), Image.Resampling.BOX).load()
        offset = 7 * count + len(images)
        for page in range(0, h, 8):
            for col in range(w):
                images.append(sum((pixels[col, page + bit] >= 128) << bit
                                  for bit in range(min(8, h - page))))
        glyphs.extend([h, y & 255, w, x & 255, offset & 255, offset >> 8,
                       round(font.getlength(char) / scale)])
    return bytes([round(9 * (ascent - descent + gap) / ascent), first, count]) + glyphs + images


def graphics(source):
    sheets = {
        "tiles": ((16, 16), True), "objects": ((16, 16), True),
        "player": ((16, 16), True), "key": ((10, 6), True), "heart": ((10, 8), True),
        "title": (None, False), "pause": (None, True),
        "background": ((128, 64), False), "background_clouds": ((128, 64), False),
        "background_castle": ((128, 64), False), "background_over_under": ((128, 64), False),
    }
    result = ['#include "game.h"\n']
    for name, (size, masked) in sheets.items():
        data = sprite(source / "assets" / f"{name}.png", size, masked)
        result.append(byte_array(f"art_{name}", data, public=not name.startswith("background")))
    result.append(byte_array("font_score", score_font(source / "assets" / "score.ttf"), public=True))

    map_data = (source / "mapdata.abc").read_text(encoding="utf-8")
    map_source = (source / "map.abc").read_text(encoding="utf-8")
    arrays = dict(re.findall(r"u8\[.*?\]\s+prog (\w+)\s*=\s*\{([^}]+)\};", map_data))
    maps = re.findall(r'\{\s*"([^"]+)",\s*(\w+),\s*(\d+),\s*(\d+),\s*BACKGROUND_(\w+)\s*\}', map_source)
    backgrounds = {
        "MOUNTAIN": "art_background", "CLOUDS": "art_background_clouds",
        "CASTLE": "art_background_castle", "OVER_UNDER": "art_background_over_under", "NONE": "NULL",
    }
    if len(maps) != 12:
        raise ValueError(f"expected 12 maps, found {len(maps)}")
    entries = []
    for title, name, width, height, background in maps:
        # ABC narrows literals to u8 and subtracts one at runtime (zero is empty).
        tiles = [(int(tile) - 1) & 255 for tile in re.findall(r"\d+", arrays[name])]
        if len(tiles) != int(width) * int(height) or tiles.count(240) != 1:
            raise ValueError(f"{name}: incorrect map dimensions or player spawn count")
        if any(192 <= tile < 240 for tile in tiles):
            raise ValueError(f"{name}: tile out of range for the four animation frames")
        extras = 15 if name == "map_wind" else 0
        if sum(tile in (241, 242, 243, 246, 248, 249, 250, 251, 252) for tile in tiles) + extras > 20:
            raise ValueError(f"{name}: too many objects")
        result.append(byte_array(name, tiles, columns=int(width)))
        result.append(f'static const AVM_PROGMEM char {name}_name[] = "{title}";\n')
        entries.append(f"    {{ {name}, {name}_name, {backgrounds[background]}, {width}, {height} }},")
    result.append("const AVM_PROGMEM Map maps[NUM_MAPS] = {\n" + "\n".join(entries) + "\n};\n")
    return "\n".join(result)


def audio(source):
    tones = (source / "sounds.abc").read_text(encoding="utf-8")
    tones = re.sub(r"//[^\n]*", "", tones)
    primary_only = {"SPRING", "COIN", "LEVEL_START", "LEVEL_COMPLETE"}
    result = []
    for name, notes in re.findall(r"\bSOUND_(\w+)\s*=\s*tones\{([^}]+)\}", tones):
        line = []
        for note, duration in re.findall(r"([A-G][1-6]#?|-)\s+(\d+)", notes):
            if note == "-":
                pitch = "r"
            else:
                pitch = f"octave {note[1]} {note[0].lower()}{note[2:]}"
            line.append(f"{pitch}:{duration}ms")
        for channel, slot in [(0, "primary"), (1, "secondary")]:
            if channel == 1 and name in primary_only:
                continue
            score = "sfx\n" if channel else ""
            score += "instrument beep { volume 16 duty 50% }\n"
            score += f"channel {channel} beep {{ {' '.join(line)} }}\n"
            result.append(byte_array(f"{name.lower()}_{slot}", compile_source(score, filename=name)))
    return "\n".join(result)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path, help="ABC examples/platformer directory")
    args = parser.parse_args()
    outputs = {"assets.c": graphics(args.source), "sounds.inc": audio(args.source)}
    for name, content in outputs.items():
        (PROJECT / name).write_text(
            "/* Generated by import_assets.py from ABC's platformer example. */\n\n" + content,
            encoding="utf-8", newline="\n",
        )


if __name__ == "__main__":
    main()
