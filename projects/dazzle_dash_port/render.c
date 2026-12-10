#include "game.h"

#include <math.h>
#include <stdio.h>

#define TEXT(x, y, text) avm_draw_text_P((x), (y), AVM_PSTR(text))
#define TEXTF(x, y, format, ...) avm_draw_textf_P((x), (y), AVM_PSTR(format), __VA_ARGS__)
#define MAIN_FONT AVM_FONT_VOLTER
#define SCORE_FONT ((avm_font_t const AVM_PROGMEM *)font_score)

static void draw_time(int16_t x, int16_t y, uint32_t frames, bool centered)
{
    char text[12];
    snprintf(text, sizeof text, "%lu.%02u", (unsigned long)(frames / FRAME_RATE),
             (unsigned)((frames % FRAME_RATE) * 2));
    uint16_t width = avm_text_width(text);
    avm_draw_text(x - (centered ? width / 2 : width), y, text);
}

static void render_menu(void)
{
    avm_draw_sprite_self_masked(13, 2, art_title, 0);
    avm_draw_sprite_plus_mask(game.menu_sprite_x - 16, -2, art_objects,
                              game.menu_sprite + (game.frame & 0x30));
    avm_draw_filled_rect_white(0, 14, 128, 2);
    avm_set_text_font(MAIN_FONT);
    if (records.campaign_active)
        TEXT(33, 29, "Resume Game");
    else
        TEXT(33, 29, "New Game");
    TEXT(33, 40, "Level Select");
    if (records.sound_on)
        TEXT(33, 51, "Sound: On");
    else
        TEXT(33, 51, "Sound: Off");
    TEXT(33, 62, "Credits");
    avm_draw_sprite_plus_mask(14, 16 + game.menu_choice * 11, art_player,
                              7 + ((game.frame >> 3) & 3));
}

static void render_credits(void)
{
    int16_t y = 61 - game.credits_y;
    avm_set_text_font(AVM_FONT_BR5D);
    TEXT(41, y + 18, "Programming");
    TEXT(37, y + 45, "Tiles and Sprites");
    TEXT(54, y + 72, "Levels");
    avm_set_text_font(MAIN_FONT);
    TEXT(32, y + 28, "Peter Brown");
    TEXT(41, y + 55, "Kenney.nl");
    TEXT(34, y + 82, "Luke Brown");
    TEXT(32, y + 93, "Peter Brown");
    avm_draw_filled_rect_black(0, 0, 128, 17);
    avm_draw_sprite_overwrite(13, 2, art_title, 0);
    avm_draw_filled_rect_white(0, 14, 128, 2);
}

static void render_level_select(void)
{
    avm_set_text_font(AVM_FONT_BR5D);
    TEXT(10, 5, "Name");
    TEXT(60, 5, "High Score");
    TEXT(97, 5, "Best Time");

    for (uint8_t row = 0; row < LEVEL_SELECT_ROWS; ++row) {
        uint8_t map = game.level_select_offset + row;
        int16_t y = row * 7 + 14;
        char const AVM_PROGMEM *name = maps[map].name;
        if (row == game.level_select_row) {
            int16_t width = (int16_t)avm_text_width_P(name);
            int16_t scroll = 0;
            if (width > 48 && game.frame >= 50) {
                scroll = (game.frame - 50) >> 2;
                if (scroll > width - 48)
                    scroll = width - 48;
            }
            avm_draw_text_P(10 - scroll, y, name);
            avm_draw_filled_rect_black(0, y - 5, 10, 6);
            TEXT(0, y, "->");
        } else {
            avm_draw_text_P(10, y, name);
            TEXTF(0, y, "%02u", (unsigned)(map + 1));
        }
        avm_draw_filled_rect_black(57, y - 5, 71, 6);
        if (records.map_high_scores[map])
            TEXTF(67, y, "%05u", (unsigned)records.map_high_scores[map]);
        else
            TEXT(75, y, "-");
        if (records.map_best_times[map])
            draw_time(124, y, records.map_best_times[map], false);
        else
            TEXT(110, y, "-");
    }

    avm_draw_filled_rect_white(0, 7, 128, 1);
    avm_draw_filled_rect_white(0, 44, 128, 1);
    avm_draw_filled_rect_white(0, 60, 128, 1);
    avm_draw_filled_rect_white(8, 0, 1, 60);
    avm_draw_filled_rect_white(58, 0, 1, 60);
    avm_draw_filled_rect_white(95, 0, 1, 60);
    TEXT(10, 51, "Entire Game");
    TEXT(10, 58, "Sum of Best");

    bool has_sum_score = true;
    bool has_sum_time = true;
    uint32_t sum_score = 0;
    uint32_t sum_time = 0;
    for (uint8_t i = 0; i < NUM_MAPS; ++i) {
        has_sum_score &= records.map_high_scores[i] != 0;
        has_sum_time &= records.map_best_times[i] != 0;
        sum_score += records.map_high_scores[i];
        sum_time += records.map_best_times[i];
    }
    if (records.high_score)
        TEXTF(65, 51, "%06lu", (unsigned long)records.high_score);
    else
        TEXT(75, 51, "-");
    if (has_sum_score)
        TEXTF(65, 58, "%06lu", (unsigned long)sum_score);
    else
        TEXT(75, 58, "-");
    if (records.best_time)
        draw_time(124, 51, records.best_time, false);
    else
        TEXT(110, 51, "-");
    if (has_sum_time)
        draw_time(124, 58, sum_time, false);
    else
        TEXT(110, 58, "-");
}

static void render_intro(void)
{
    avm_set_text_font(SCORE_FONT);
    TEXTF(43, 27, "%06lu", (unsigned long)game.total_score);
    if (game.screen == SCORE_TALLY || game.time_left) {
        avm_set_text_font(MAIN_FONT);
        TEXT(25, 7, "Level Complete!");
        avm_set_text_font(AVM_FONT_BR5D);
        TEXTF(41, 35, "%05u", (unsigned)game.score);
        draw_time(87, 35, game.time_left, false);
    } else {
        avm_set_text_font(MAIN_FONT);
        TEXT(37, 7, "Get Ready!");
        if (game.total_score) {
            avm_set_text_font(AVM_FONT_BR5D);
            TEXT(94, 21, "Total Time");
            avm_draw_filled_rect_white(94, 22, 34, 1);
            draw_time(111, 29, game.total_time, true);
        }
    }
    if (game.screen == INTRO && game.time_left) {
        avm_set_text_font(AVM_FONT_BR5D);
        if (game.new_best_time) {
            TEXT(93, 37, "New Level");
            TEXT(93, 44, "Best Time!");
            avm_draw_filled_rect_white(91, 46, 37, 1);
            draw_time(110, 53, TIME_LIMIT_FRAMES - game.time_left, true);
        }
        if (game.new_high_score) {
            uint8_t map = game.current_map - 1;
            TEXT(2, 37, "New Level");
            TEXT(1, 44, "High Score!");
            avm_draw_filled_rect_white(0, 46, 37, 1);
            TEXTF(7, 53, "%05u", (unsigned)records.map_high_scores[map]);
        }
    }
    avm_draw_sprite_plus_mask(56, 37, art_player, 7 + ((game.frame >> 3) & 3));
    avm_set_text_font(AVM_FONT_BR5D);
    TEXTF(72, 49, "x%u", (unsigned)game.lives);
    avm_set_text_font(MAIN_FONT);
    if ((game.frame & 0x3f) < 0x30)
        TEXT(44, 64, "Press A");
}

static const AVM_PROGMEM uint8_t ending_tiles[5][8] = {
    { 255, 255, 255, 255, 255, 255, 132, 255 },
    { 255, 255, 255, 255, 255, 255, 132, 255 },
    { 255, 255, 255, 255, 255,  92, 132, 255 },
    { 255, 255, 255, 255, 255, 147, 148, 149 },
    {   1,   1,   1,   1,   1,   1,   1,   1 },
};

static void render_ending(void)
{
    avm_set_sprite(art_tiles);
    for (uint8_t y = 0; y < 5; ++y) {
        for (uint8_t x = 0; x < 8; ++x) {
            uint8_t tile = ending_tiles[y][x];
            if (tile != TILE_EMPTY)
                avm_draw_plus_mask(x * TILE_SIZE, y * TILE_SIZE - 8, tile);
        }
    }

    avm_set_text_font(MAIN_FONT);
    if (game.screen == GAME_OVER) {
        TEXT(1, 8, "Game Over...");
        avm_set_sprite(art_objects);
        uint8_t phase = (game.frame >> 4) & 3;
        avm_draw_plus_mask(76, 8, OBJ_MOB + phase * 16);
        avm_draw_plus_mask(27, 15, OBJ_FLY + phase * 16);
        phase = (phase + 1) & 3;
        avm_draw_plus_mask(13, 40, OBJ_HELM + phase * 16);
        phase = (phase + 1) & 3;
        avm_draw_plus_mask(38, 40, OBJ_HORN + phase * 16);
        phase = (phase + 1) & 3;
        avm_draw_plus_mask(74, 40, OBJ_HORN + phase * 16);
        avm_draw_plus_mask(58, 21, OBJ_BAT + phase * 16);
        avm_draw_plus_mask(56, 39, 64);
    } else {
        static const AVM_PROGMEM uint8_t frames[] = { 0, 0, 6, 5, 6, 0, 0, 0 };
        TEXT(1, 8, "Game Complete!");
        avm_set_text_font(SCORE_FONT);
        TEXTF(19, 22, "%06lu", (unsigned long)game.total_score);
        draw_time(40, 44, game.total_time, true);
        avm_set_text_font(AVM_FONT_BR5D);
        if (game.new_high_score)
            TEXT(13, 29, "New High Score!");
        if (game.new_best_time)
            TEXT(14, 52, "New Best Time!");
        avm_draw_sprite_plus_mask(76, 8, art_player, frames[(game.frame >> 3) & 7]);
    }
}

static void draw_background(Map const AVM_PROGMEM *map, int16_t camera_x, int16_t camera_y)
{
    uint8_t const AVM_PROGMEM *background = map->background;
    if (!background)
        return;
    int16_t x = -((camera_x >> 2) & 255);
    uint16_t height = map->height * TILE_SIZE - (camera_y + 64);
    int16_t y = (height >> 2) & 63;
    avm_set_sprite(background);
    avm_draw_overwrite(x, y - 64, 0);
    avm_draw_overwrite(x + 128, y - 64, 1);
    uint8_t frame = height >= 256 ? 0 : 2;
    avm_draw_overwrite(x >= -128 ? x : x + 256, y, frame);
    avm_draw_overwrite(x + 128, y, frame + 1);
}

static void draw_tiles(Map const AVM_PROGMEM *map, int16_t camera_x, int16_t camera_y)
{
    // Up to nine columns and five rows intersect the 128 x 64 view.
    uint8_t window[5][9];
    uint8_t cx = camera_x / TILE_SIZE;
    uint8_t cy = camera_y / TILE_SIZE;
    uint8_t animation = (game.frame << 2) & 0x30;
    for (uint8_t y = 0; y < 5; ++y) {
        uint8_t const AVM_PROGMEM *row = map->tiles + (uint16_t)(cy + y) * map->width + cx;
        for (uint8_t x = 0; x < 9; ++x) {
            uint8_t tile = row[x];
            if (tile >= TILE_PLAYER)
                tile = TILE_EMPTY;
            else if (tile >= 176)
                tile += animation;
            window[y][x] = tile;
        }
    }
    avm_set_sprite(art_tiles);
    avm_draw_tilemap_u8_plus_mask_skip(-(camera_x & 15), -(camera_y & 15),
                                      &window[0][0], 9, 5, 9);
}

static void draw_actors(int16_t camera_x, int16_t camera_y)
{
    avm_set_sprite(art_objects);
    for (uint8_t i = 0; i < MAX_OBJECTS; ++i) {
        Object const *object = &game.objects[i];
        uint8_t frame = object->type;
        if (frame == OBJ_NONE)
            continue;
        if (object->death_frames) {
            if (object->death_frames & 4)
                continue;
            frame += 64;
        } else if (!game.death_frames) {
            frame += (game.frame + i * 173u) & 0x30;
        }
        avm_draw_plus_mask(object->x - camera_x, object->y - camera_y, frame);
    }
    if (!game.invincibility || (game.frame & 4) == 0) {
        uint8_t frame = game.facing_right ? 7 : 0;
        if (!game.grounded)
            frame += 4;
        else if (game.moving)
            frame += (game.frame >> 3) & 3;
        if (game.death_frames)
            frame = 5;
        avm_draw_sprite_plus_mask((int16_t)(roundf(game.px) - game.camera_x) - PLAYER_X_OFFSET,
                                  (int16_t)roundf(game.py) - camera_y - PLAYER_Y_OFFSET,
                                  art_player, frame);
    }
}

static void render_level(void)
{
    Map const AVM_PROGMEM *map = &maps[game.current_map];
    int16_t camera_x = (int16_t)roundf(game.camera_x);
    int16_t camera_y = (int16_t)roundf(game.camera_y);
    draw_background(map, camera_x, camera_y);
    draw_tiles(map, camera_x, camera_y);
    draw_actors(camera_x, camera_y);

    for (uint8_t i = 0; i < MAX_HEARTS; ++i)
        avm_draw_sprite_plus_mask(119 - i * 9, 0, art_heart, i < game.hearts);
    for (uint8_t i = 0; i < game.keys_required; ++i)
        avm_draw_sprite_plus_mask(119 - i * 9, 8, art_key, i >= game.keys);
    avm_draw_filled_rect_black(0, 0, 20, 6);
    avm_draw_filled_rect_black(57, 0, 13, 6);
    avm_set_text_font(AVM_FONT_BR5D);
    TEXTF(0, 5, "%05u", (unsigned)game.score);
    TEXTF(58, 5, "%03u", (unsigned)((game.time_left + FRAME_RATE - 1) / FRAME_RATE));

    if (game.level_start) {
        int16_t x = 0;
        if (game.level_start >= LEVEL_START_FRAMES - 12)
            x = (game.level_start - (LEVEL_START_FRAMES - 12)) * 10;
        else if (game.level_start <= 12)
            x = (game.level_start - 12) * 10;
        avm_set_text_font(MAIN_FONT);
        avm_draw_filled_rect_black(x, 23, 128, 13);
        avm_draw_text_P(x + 64 - avm_text_width_P(map->name) / 2, 32, map->name);
    }
}

static void render_pause(bool confirm)
{
    render_level();
    avm_draw_sprite_plus_mask(0, 0, art_pause, 0);
    avm_set_text_font(MAIN_FONT);
    if (confirm) {
        TEXT(68, 8, "Delete Save");
        TEXT(75, 24, "No");
        TEXT(75, 36, "Yes");
    } else {
        TEXT(80, 8, "Paused");
        TEXT(75, 24, "Resume");
        if (records.sound_on)
            TEXT(75, 36, "Sound: On");
        else
            TEXT(75, 36, "Sound: Off");
        TEXT(75, 48, "Main Menu");
        if (game.single_level)
            TEXT(75, 60, "Restart");
        else
            TEXT(75, 60, "End Game");
    }
    TEXT(66, 24 + 12 * game.pause_choice, ">");
    avm_draw_filled_rect_white(66, 9, 62, 2);
}

__attribute__((noinline)) void render(void)
{
    avm_set_text_mode(AVM_TEXT_WHITE_TRANSPARENT);
    switch (game.screen) {
    case MENU: render_menu(); break;
    case LEVEL:
    case LEVEL_COMPLETE: render_level(); break;
    case PAUSE: render_pause(false); break;
    case CONFIRM: render_pause(true); break;
    case INTRO:
    case SCORE_TALLY: render_intro(); break;
    case VICTORY:
    case GAME_OVER: render_ending(); break;
    case LEVEL_SELECT: render_level_select(); break;
    case CREDITS: render_credits(); break;
    }
}
