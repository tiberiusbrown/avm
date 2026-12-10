#include "game.h"

#include <string.h>

const int8_t direction_x[4] = { 0, 1, 0, -1 };
const int8_t direction_y[4] = { -1, 0, 1, 0 };

// Five bits for the floor and four for the object keep both the live board
// and its undo snapshot in guest RAM alongside the completion bitset.
const AVM_PROGMEM TileFrames tile_frames = {
    .floor = {
        T_DIRT, T_FLAG, T_WATER_FILL,
        T_ONEWAY, T_ONEWAY + 4, T_ONEWAY + 8, T_ONEWAY + 12,
        T_TUNNEL, T_TUNNEL + 4, T_TUNNEL + 8, T_TUNNEL + 12,
        T_TUNNEL + 16, T_TUNNEL + 20, T_TUNNEL + 24, T_TUNNEL + 28,
        T_ICE, T_ICE_CRACKED, T_WATER, T_BLOCK_CRYS,
        T_MIRROR_ROT, T_MIRROR_ROT + 4, T_MIRROR_ROT + 8, T_MIRROR_ROT + 12,
        T_BLOCK, T_BLOCK_BRICK,
    },
    .objects = {
        T_DIRT, T_BLOCK_MOVE, T_MIRROR, T_MIRROR + 4, T_MIRROR + 8, T_MIRROR + 12,
        T_ANTITANK, T_ANTITANK + 4, T_ANTITANK + 8, T_ANTITANK + 12,
        T_ANTITANK_B, T_ANTITANK_B + 4, T_ANTITANK_B + 8, T_ANTITANK_B + 12,
    },
};

static uint8_t read_nibble(uint8_t const *data, uint8_t index)
{
    return (data[index >> 1] >> ((index & 1) * 4)) & 15;
}

static void write_nibble(uint8_t *data, uint8_t index, uint8_t value)
{
    uint8_t shift = (index & 1) * 4;
    data[index >> 1] = (data[index >> 1] & ~(15u << shift)) | ((value & 15u) << shift);
}

static uint8_t floor_code(uint8_t index)
{
    uint8_t low = read_nibble(game.board.floor_low, index);
    uint8_t high = (game.board.floor_high[index >> 3] >> (index & 7)) & 1;
    return low | (high << 4);
}

uint8_t tile_at(uint8_t index)
{
    return tile_frames.floor[floor_code(index)];
}

uint8_t object_at(uint8_t index)
{
    return tile_frames.objects[read_nibble(game.board.objects, index)];
}

void set_tile(uint8_t index, uint8_t tile)
{
    uint8_t code;
    if (tile <= T_WATER_FILL)
        code = tile >> 2;
    else if (tile <= T_ICE_CRACKED)
        code = (tile >> 2) - 1;
    else if (tile == T_WATER)
        code = 17;
    else if (tile == T_BLOCK_CRYS)
        code = 18;
    else if (tile < T_ANTITANK)
        code = 19 + ((tile - T_MIRROR_ROT) >> 2);
    else
        code = tile == T_BLOCK ? 23 : 24;
    write_nibble(game.board.floor_low, index, code);
    uint8_t mask = 1u << (index & 7);
    if (code & 16)
        game.board.floor_high[index >> 3] |= mask;
    else
        game.board.floor_high[index >> 3] &= ~mask;
}

void set_object(uint8_t index, uint8_t object)
{
    uint8_t code = 0;
    if (object == T_BLOCK_MOVE)
        code = 1;
    else if (object >= T_ANTITANK)
        code = 6 + ((object - T_ANTITANK) >> 2);
    else if (object >= T_MIRROR)
        code = 2 + ((object - T_MIRROR) >> 2);
    write_nibble(game.board.objects, index, code);
}

void board_row(uint8_t row, uint8_t frames[BOARD_SIZE], TileFrames const *palette)
{
    // Every occupied tile has an opaque object sprite at all three sizes.
    uint8_t index = row * BOARD_SIZE;
    const uint8_t *objects = game.board.objects + (index >> 1);
    const uint8_t *floors = game.board.floor_low + (index >> 1);
    uint16_t high = game.board.floor_high[index >> 3] |
        ((uint16_t)game.board.floor_high[(index >> 3) + 1] << 8);
    for (uint8_t i = 0; i < BOARD_SIZE; i += 2) {
        uint8_t o = *objects++;
        uint8_t t = *floors++;
        uint8_t lo = o & 15;
        frames[i] = lo ? palette->objects[lo] : palette->floor[(t & 15) | ((high & 1) << 4)];
        frames[i + 1] = (o >> 4) ? palette->objects[o >> 4] : palette->floor[(t >> 4) | ((high & 2) << 3)];
        high >>= 2;
    }
}

bool solid(uint8_t x, uint8_t y)
{
    if (x >= BOARD_SIZE || y >= BOARD_SIZE)
        return true;
    uint8_t i = cell(x, y);
    return tile_at(i) >= T_FIRST_SOLID || object_at(i) >= T_FIRST_SOLID;
}

bool opaque(uint8_t x, uint8_t y)
{
    if (x >= BOARD_SIZE || y >= BOARD_SIZE)
        return true;
    uint8_t i = cell(x, y);
    return tile_at(i) >= T_FIRST_OPAQUE || object_at(i) >= T_FIRST_OPAQUE;
}

uint8_t find_other_tunnel(uint8_t index)
{
    uint8_t tile = tile_at(index);
    for (uint16_t i = 0; i < BOARD_CELLS; ++i) {
        if (i != index && tile_at(i) == tile && object_at(i) < T_FIRST_SOLID)
            return i;
    }
    return index;
}

void adjust_camera(void)
{
    if (save.tile_size == SIZE_TINY) {
        game.target_x = game.target_y = 0;
        return;
    }
    uint8_t size = save.tile_size == SIZE_NORMAL ? 8 : 6;
    int16_t y = game.tank_y * size;
    int16_t min = y - 28;
    int16_t max = y + size - 36;
    int16_t target = game.target_y;
    if (target < min)
        target = min;
    if (target > max)
        target = max;
    if (target < 0)
        target = 0;
    int16_t bottom = save.tile_size == SIZE_NORMAL ? 64 : 31;
    if (target > bottom)
        target = bottom;
    game.target_x = 0;
    game.target_y = target;
}

__attribute__((noinline)) void load_level(void)
{
    Level const AVM_PROGMEM *record = level_record(game.set, game.level);
    uint8_t const AVM_PROGMEM *stream = level_data(record->tiles);
    memset(&game.board, 0, sizeof game.board);
    memset(game.tunnel_count, 0, sizeof game.tunnel_count);
    memset(game.occupied, 0, sizeof game.occupied);
    memset(game.last_tunneled, 0, sizeof game.last_tunneled);
    uint16_t i = 0;
    while (i < BOARD_CELLS) {
        uint8_t tile = *stream++;
        uint8_t count = tile & 3;
        if (tile >= 0xe0) {
            count = tile - 0xdf;
            tile = T_DIRT;
        } else {
            tile &= 0xfc;
            if (!count)
                count = *stream++;
        }
        if (tile == T_DIRT) {
            i += count;
            continue;
        }
        while (count--) {
            if (tile == T_TANK) {
                game.tank_x = i & 15;
                game.tank_y = i >> 4;
            } else if (tile == T_BLOCK_MOVE ||
                       (tile >= T_ANTITANK && tile < T_ANTITANK_B) ||
                       (tile >= T_MIRROR && tile < T_MIRROR_ROT)) {
                set_object(i, tile);
            } else {
                set_tile(i, tile);
                if (tile >= T_TUNNEL && tile < T_ICE)
                    ++game.tunnel_count[(tile - T_TUNNEL) >> 2];
            }
            ++i;
        }
    }
    game.direction = DIR_U;
    game.target_x = game.target_y = 0;
    adjust_camera();
    game.camera_x = game.target_x;
    game.camera_y = game.target_y;
    game.shooting = game.first_move = game.in_water = game.dead = game.victory = false;
    game.just_moved = game.blocked_tunnel = game.can_undo = false;
    game.panning = game.can_pan = game.pan_used = false;
    game.animation = game.moving_count = 0;
    game.moves = game.shots = 0;
    game.scan_needed = true;
}

void save_undo(void)
{
    game.undo.board = game.board;
    game.undo.moves = game.moves;
    game.undo.shots = game.shots;
    game.undo.tank_x = game.tank_x;
    game.undo.tank_y = game.tank_y;
    game.undo.direction = game.direction;
    game.undo.blocked_tunnel = game.blocked_tunnel;
    memcpy(game.undo.occupied, game.occupied, sizeof game.occupied);
    memcpy(game.undo.last_tunneled, game.last_tunneled, sizeof game.last_tunneled);
    game.can_undo = true;
}

void undo_action(void)
{
    if (!game.can_undo)
        return;
    game.board = game.undo.board;
    game.moves = game.undo.moves;
    game.shots = game.undo.shots;
    game.tank_x = game.undo.tank_x;
    game.tank_y = game.undo.tank_y;
    game.direction = game.undo.direction;
    game.blocked_tunnel = game.undo.blocked_tunnel;
    memcpy(game.occupied, game.undo.occupied, sizeof game.occupied);
    memcpy(game.last_tunneled, game.undo.last_tunneled, sizeof game.last_tunneled);
    game.in_water = game.just_moved = game.victory = game.dead = game.shooting = false;
    game.animation = game.moving_count = 0;
    game.can_undo = false;
    game.scan_needed = true;
}
