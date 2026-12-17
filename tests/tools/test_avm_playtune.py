import subprocess
import sys
from pathlib import Path

import pytest

TOOL = Path(__file__).resolve().parents[2] / "tools" / "avm_playtune.py"
sys.path.insert(0, str(TOOL.parent))
from avm_playtune import convert, parse_scores, period

SOURCE = """
#include <ArduboyPlaytune.h>
// const byte commented[] = {0xf0};
const byte PROGMEM theme[] = {
    0x90, 69, 0x91, 60, 0, 250, /* both channels */
    0x80, 0x01, 0x00,           // channel 0 rests for 256 ms
    0x90, 72, 0, 4,
    0x80, 0x81, 0xf0,
};
const unsigned char loop[] PROGMEM = {0x91, 24, 1, 0, 0x92, 60, 0xe0};
"""


def test_voices_follow_their_channels():
    (name, theme), (_, loop) = parse_scores(SOURCE)
    assert name == "theme"
    segments, repeats, ignored = convert(name, theme)
    assert not repeats and not ignored
    assert segments[0] == [(2273, 250), (0, 256), (1911, 4)]
    assert segments[1] == [(3822, 510)]
    segments, repeats, ignored = convert("loop", loop)
    assert repeats and ignored == {2}
    assert segments[1] == [(30578, 256)]
    assert segments[0] == [(0, 256)]
    # Both sequences last as long as each other, so loops stay together.
    for voices in (segments, convert(name, theme)[0]):
        assert len({sum(ms for _, ms in v) for v in voices.values()}) == 1


def test_long_waits_are_split_and_periods_limited():
    segments, _, _ = convert("long", [0x91, 0] + [0x7F, 0xFF] * 3 + [0xF0])
    assert segments[1] == [(32767, 65535), (32767, 32766)]
    assert period(127) == 80 and period(0) == 32767


def test_a_restart_with_no_duration_ends():
    assert convert("empty", [0x90, 60, 0xE0])[1] is False


@pytest.mark.parametrize("score", [[], [0x90], [0, 10], [0xA0, 0xF0]])
def test_malformed_scores_are_rejected(score):
    with pytest.raises(ValueError):
        convert("bad", score)


def test_command_line(tmp_path):
    source = tmp_path / "score.h"
    source.write_text(SOURCE, encoding="utf-8")
    output = tmp_path / "out.h"
    result = subprocess.run(
        [sys.executable, str(TOOL), str(source), "-o", str(output)],
        capture_output=True, text=True,
    )
    assert result.returncode == 0, result.stderr
    assert "ignored channel(s) 2" in result.stderr
    header = output.read_text(encoding="utf-8")
    assert "theme_melody[] = {\n    3822, 510,\n    AVM_TONES_END\n};" in header
    assert "loop_harmony[] = {\n    0, 256,\n    AVM_TONES_REPEAT\n};" in header
    source.write_text("int x;", encoding="utf-8")
    assert subprocess.run([sys.executable, str(TOOL), str(source)],
                          capture_output=True).returncode == 1
