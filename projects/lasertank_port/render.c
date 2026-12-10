#include "game.h"

#include <stdio.h>

static void draw_board(uint8_t size, avm_draw_mode_t mode, uint8_t animation)
{
    TileFrames palette;
    memcpy_P(&palette, &tile_frames, sizeof palette);
    for (uint8_t i = 0; i < sizeof palette.floor; ++i)
        palette.floor[i] += animation;
    for (uint8_t i = 0; i < sizeof palette.objects; ++i)
        palette.objects[i] += animation;
    if (size == 4)
        palette.floor[0] = UINT8_MAX;

    uint8_t frames[BOARD_SIZE];
    int16_t x = -game.camera_x;
    int16_t y = -game.camera_y;
    for (uint8_t row = 0; row < BOARD_SIZE; ++row, y += size) {
        if (y <= -size)
            continue;
        if (y >= 64)
            break;
        board_row(row, frames, &palette);
        avm_draw_tilemap_ex(x, y, frames, BOARD_SIZE, 1, BOARD_SIZE, mode, false, size == 4);
    }
}

static void draw_laser(uint8_t size)
{
    uint8_t index = cell(game.laser_x, game.laser_y);
    uint8_t object = object_at(index);
    uint8_t floor = tile_at(index);
    uint8_t frame = game.laser_direction;
    if (object >= T_MIRROR && object < T_MIRROR_ROT)
        frame = 4 + ((object - T_MIRROR) >> 2);
    if (floor >= T_MIRROR_ROT && floor < T_ANTITANK)
        frame = 4 + ((floor - T_MIRROR_ROT) >> 2);
    int16_t x = game.laser_x * size - game.camera_x;
    int16_t y = game.laser_y * size - game.camera_y;
    if (size == 8)
        avm_draw_sprite_plus_mask(x, y, art_lasers, frame);
    else
        avm_draw_plus_mask(x, y, 0xd0 + frame);
}

static void draw_coordinates(uint8_t size)
{
    int16_t x = -game.camera_x;
    int16_t y = -game.camera_y;
    uint8_t width = BOARD_SIZE * size;
    if (game.camera_x > 0 || size == 6) {
        avm_draw_filled_rect_white(x + width, y - 1, 1, width + 1);
        for (uint8_t i = 0; i < BOARD_SIZE; ++i) {
            if (size == 8)
                avm_draw_overwrite(x + width + 2, y + i * size, T_NUMBERS + i);
            else
                avm_draw_plus_mask(x + width + 2, y + i * size, T_NUMBERS + i);
        }
    }
    if (game.panning && (game.camera_x <= 0 || size == 6)) {
        avm_draw_filled_rect_black(0, y - 1, size + 2, width + 1);
        avm_draw_filled_rect_white(size, y - 1, 1, width + 1);
        for (uint8_t i = 0; i < BOARD_SIZE; ++i) {
            if (size == 8)
                avm_draw_overwrite(0, y + i * size, T_NUMBERS + i);
            else
                avm_draw_plus_mask(0, y + i * size, T_NUMBERS + i);
        }
    }
    if (game.camera_y > width - 64) {
        avm_draw_filled_rect_white(x - 1, y + width, width + 1, 1);
        for (uint8_t i = 0; i < BOARD_SIZE; ++i) {
            if (size == 8)
                avm_draw_overwrite(x + i * size, y + width + 2, T_LETTERS + i);
            else
                avm_draw_plus_mask(x + i * size, y + width + 2, T_LETTERS + i);
        }
    } else if (game.panning) {
        avm_draw_filled_rect_black(x - 1, 0, width + 1, size + 2);
        avm_draw_filled_rect_white(x - 1, size, width + 1, 1);
        for (uint8_t i = 0; i < BOARD_SIZE; ++i) {
            if (size == 8)
                avm_draw_overwrite(x + i * size, 0, T_LETTERS + i);
            else
                avm_draw_plus_mask(x + i * size, 0, T_LETTERS + i);
        }
    }
}

static void render_hud(uint8_t size)
{
    Level const AVM_PROGMEM *record = level_record(game.set, game.level);
    char const AVM_PROGMEM *difficulty = difficulties[record->difficulty];
    int16_t middle = size == 4 ? 97 : 113;
    char level[20];
    avm_set_text_font(AVM_FONT_BR5D);
    if (size == 4)
        snprintf(level, sizeof level, "Level %u/%u", (unsigned)(game.level + 1),
                 (unsigned)level_sets[game.set].count);
    else
        snprintf(level, sizeof level, "%u", (unsigned)(game.level + 1));
    avm_draw_text(middle - avm_text_width(level) / 2, 5, level);
    avm_draw_text_P(middle - avm_text_width_P(difficulty) / 2, 12, difficulty);
    if (size == 4) {
        avm_draw_filled_rect_white(64, 0, 1, 64);
        avm_draw_filled_rect_white(66, 14, 62, 1);
        TEXT(66, 24, "Moves:");
        TEXT(69, 35, "Shots:");
        avm_set_text_font(AVM_FONT_PIXELOIDSANS);
        TEXTF(93, 25, "%u", (unsigned)game.moves);
        TEXTF(93, 36, "%u", (unsigned)game.shots);
    } else {
        avm_draw_filled_rect_white(96, 0, 1, 64);
        avm_draw_filled_rect_white(98, 14, 30, 1);
        TEXTF(98, 22, "M: %u", (unsigned)game.moves);
        TEXTF(100, 29, "S: %u", (unsigned)game.shots);
    }
}

__attribute__((noinline)) void render_level(void)
{
    uint8_t size;
    avm_draw_mode_t mode = AVM_DRAW_MODE_PLUS_MASK;
    if (save.tile_size == SIZE_TINY) {
        size = 4;
        avm_set_sprite(art_tiles4);
    } else if (save.tile_size == SIZE_SMALL) {
        size = 6;
        avm_set_sprite(art_tiles6);
    } else {
        size = 8;
        mode = AVM_DRAW_MODE_OVERWRITE;
        avm_set_sprite(art_tiles8);
    }
    uint8_t animation = save.tile_animation ? (game.frame >> 2) & 3 : 0;
    draw_board(size, mode, animation);
    if (game.shooting)
        draw_laser(size);
    if (!game.dead && (game.first_move || (game.frame & 15) >= 5)) {
        int16_t x = game.tank_x * size - game.camera_x;
        int16_t y = game.tank_y * size - game.camera_y;
        if (size == 8)
            avm_draw_overwrite(x, y, T_TANK + game.direction);
        else
            avm_draw_plus_mask(x, y, T_TANK + game.direction);
    }
    if (game.screen != PAUSE && (size == 4 || (size == 6 && !game.panning)))
        render_hud(size);
    if (size == 8 || (size == 6 && game.panning))
        draw_coordinates(size);
}
