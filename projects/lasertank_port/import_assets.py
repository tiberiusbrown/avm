"""Import the Arduboy LaserTank checkout's levels, screens, and sound cues."""

import argparse
import re
import struct
import sys
from pathlib import Path

from PIL import Image

PROJECT = Path(__file__).resolve().parent
sys.path.insert(0, str(PROJECT.parents[1]))
from tools.avm_music import compile_source

STR = r'"(?:[^"\\\n]|\\.)*"'
SETS = (("standard", 2030), ("tutorial_objects", 16),
        ("tutorial_beginner", 112), ("tutorial_tricks", 92))


def source_text(path):
    return path.read_text(encoding="utf-8")


def unquote(token):
    escapes = {"0": "\0", "n": "\n", "r": "\r", "t": "\t",
               '"': '"', "'": "'", "\\": "\\"}
    def decode(match):
        escape = match[1]
        if len(escape) == 3:
            return chr(int(escape[1:], 16))
        return escapes.get(escape, "\\")
    return re.sub(r"\\(x[0-9a-fA-F]{2}|.)", decode, token[1:-1]).encode("latin-1")


def c_array(name, data, public=False):
    storage = "" if public else "static "
    lines = ["    " + ", ".join(f"0x{byte:02x}" for byte in data[i:i + 16]) + ","
             for i in range(0, len(data), 16)]
    return f"{storage}const AVM_PROGMEM uint8_t {name}[] = {{\n" + "\n".join(lines) + "\n};"


def check_level(tiles, name):
    i = covered = tanks = 0
    while i < len(tiles):
        byte = tiles[i]
        i += 1
        if byte >= 0xe0:
            tile, count = 0, byte - 0xdf
        else:
            tile, count = byte & 0xfc, byte & 3
            if not count:
                count = tiles[i]
                i += 1
        if not count or tile not in {
            0, 4, 8, 64, 68, 80, 96, 180, 184, 188, 220,
            *range(16, 64, 4), *range(112, 160, 4),
        }:
            raise ValueError(f"{name}: bad tile run {tile}/{count}")
        covered += count
        tanks += count if tile == 220 else 0
    if covered != 256 or tanks != 1:
        raise ValueError(f"{name}: expected 256 squares and one tank, got {covered}/{tanks}")


def catalog(source):
    record_size = 21
    header_size = record_size * sum(count for _, count in SETS)
    data = bytearray()
    records = bytearray()
    offsets = {}

    def offset(value):
        if value not in offsets:
            offsets[value] = header_size + len(data)
            data.extend(value)
        return offsets[value].to_bytes(3, "little")

    tile_array = re.compile(r"u8\[(\d+)\] prog (\w+)\s*=\s*\{([^}]+)\};")
    entry = re.compile(
        rf"\{{\s*(LEVELS_\w+_\d+),\s*({STR}),\s*({STR}),\s*({STR}),\s*"
        rf"(\d+),\s*(\d+),\s*(\d+),\s*(\d+),\s*({STR}),\s*\}}"
    )
    for name, count in SETS:
        contents = source_text(source / "levels" / f"{name}.abc")
        boards = {}
        for length, key, body in tile_array.findall(contents):
            tiles = bytes(int(n) for n in re.findall(r"\d+", body))
            if len(tiles) != int(length):
                raise ValueError(f"{key}: bad stream length")
            check_level(tiles, key)
            boards[key] = tiles
        entries = entry.findall(contents)
        if len(boards) != count or len(entries) != count:
            raise ValueError(f"{name}: expected {count} complete records")
        for board, title, author, hint, lines, difficulty, moves, shots, initials in entries:
            records.extend(offset(boards[board]))
            for token in (title, author, hint, initials):
                records.extend(offset(unquote(token) + b"\0"))
            records.extend(struct.pack("<HHBB", int(moves), int(shots), int(lines), int(difficulty)))
    assert len(records) == header_size
    return records + data


def sprite(path, w, h, masked):
    with Image.open(path) as image:
        pixels = image.convert("RGBA")
    if pixels.width % w or pixels.height % h:
        raise ValueError(f"invalid sprite sheet dimensions: {path}")
    data = bytearray([w, h])
    for top in range(0, pixels.height, h):
        for left in range(0, pixels.width, w):
            for page in range(0, h, 8):
                for x in range(w):
                    bitmap = mask = 0
                    for y in range(min(8, h - page)):
                        value, _, _, alpha = pixels.getpixel((left + x, top + page + y))
                        if alpha >= 128:
                            mask |= 1 << y
                            if value >= 128:
                                bitmap |= 1 << y
                    data.append(bitmap)
                    if masked:
                        data.append(mask)
    return data


def set_descriptions(source):
    declarations = re.findall(
        rf"\{{\s*({STR}),\s*((?:{STR}\s*)+),\s*(\d+),\s*LEVELS_\w+\s*\}}",
        source_text(source / "main.abc"),
    )
    if len(declarations) != len(SETS):
        raise ValueError("unexpected number of set descriptions")
    strings = []
    entries = []
    first = 0
    for i, ((title, text, lines), (_, count)) in enumerate(zip(declarations, SETS)):
        strings.append(f"static const AVM_PROGMEM char set_{i}_name[] = {title};")
        strings.append(f"static const AVM_PROGMEM char set_{i}_description[] =\n    " +
                       "\n    ".join(re.findall(STR, text)) + ";")
        entries.append(f"    {{ set_{i}_name, set_{i}_description, {first}, {count}, {lines} }},")
        first += count
    return "\n".join(strings + ["", "const AVM_PROGMEM LevelSet level_sets[NUM_SETS] = {",
                                *entries, "};"])


def help_pages(source):
    parts = re.split(r"case\((\d+)\)", source_text(source / "help.abc"))
    pages = dict(zip(map(int, parts[1::2]), parts[2::2]))
    if sorted(pages) != list(range(26)):
        raise ValueError("expected 26 help pages")
    definitions = []
    entries = []
    for page in range(25):
        body = pages[page]
        text = re.search(rf"\$draw_text\(\s*0,\s*20,\s*((?:{STR}\s*)+)\);", body)[1]
        definitions.append(f"static const AVM_PROGMEM char help_{page}_text[] =\n    " +
                           "\n    ".join(re.findall(STR, text)) + ";")
        board = re.search(r"draw_help_map\(\{([^}]+)\}\)", body)
        frames = "NULL"
        if board:
            frames = f"help_{page}_tiles"
            definitions.append(f"static const AVM_PROGMEM uint8_t {frames}[16] = {{"
                               + board[1].rstrip() + "\n};")
        entries.append(f"    {{ help_{page}_text, {frames} }},")
    return "\n".join(definitions + ["", "static const AVM_PROGMEM HelpPage help_pages[] = {",
                                    *entries, "};"])


def sounds(source):
    data = []
    tones = source_text(source / "sfx.abc")
    for name, notes in re.findall(r"SFX_(\w+)\s*=\s*tones\{([^}]+)\}", tones):
        tokens = []
        for note, duration in re.findall(r"([A-G][1-6]#?|-)\s+(\d+)", notes):
            pitch = "r" if note == "-" else f"octave {note[1]} {note[0].lower()}{note[2:]}"
            tokens.append(f"{pitch}:{duration}ms")
        for channel, slot in ((0, "primary"), (1, "secondary")):
            if channel and name in ("VICTORY", "DEFEAT"):
                continue
            score = "sfx\n" if channel else ""
            score += "instrument beep { volume 16 duty 50% }\n"
            score += f"channel {channel} beep {{ {' '.join(tokens)} }}\n"
            data.append(c_array(f"{name.lower()}_{slot}", compile_source(score, filename=name)))
    return "\n\n".join(data)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("checkout", type=Path, help="original arduboy_lasertank checkout")
    args = parser.parse_args()
    src = args.checkout / "src"
    levels = catalog(src)
    sheets = (("tiles4", 4, 4, True), ("tiles6", 6, 6, True), ("tiles8", 8, 8, False),
              ("arrows", 9, 9, True), ("lasers", 7, 7, True))
    outputs = {
        "graphics.inc": "\n\n".join(c_array("art_" + name, sprite(src / "img" / f"{name}.png", w, h, masked), True)
                                    for name, w, h, masked in sheets),
        "sets.inc": set_descriptions(src),
        "help.inc": help_pages(src),
        "sounds.inc": sounds(src),
    }
    (PROJECT / "levels.bin").write_bytes(levels)
    for name, content in outputs.items():
        (PROJECT / name).write_text("/* Generated by import_assets.py. */\n\n" + content + "\n",
                                    encoding="utf-8", newline="\n")


if __name__ == "__main__":
    main()
