#include "game.h"

#include <stdio.h>
#include <string.h>

enum { HELP_PAGES = 26 };

typedef struct {
    char const AVM_PROGMEM *text;
    uint8_t const AVM_PROGMEM *tiles;
} HelpPage;

#include "help.inc"

static void title(void)
{
    avm_set_text_font(AVM_FONT_THIRDDIMENSION);
    TEXT(16, 12, "LaserTank");
    avm_draw_filled_rect_white(0, 14, 128, 2);
}

static void draw_arrow(int16_t x, int16_t y, uint8_t frame)
{
    avm_draw_sprite_plus_mask(x, y, art_arrows, frame);
}

static uint8_t arrow_offset(void)
{
    return (game.frame >> 4) & 1;
}

static void center_program(int16_t x, int16_t y, char const AVM_PROGMEM *text)
{
    avm_draw_text_P(x - avm_text_width_P(text) / 2, y, text);
}

void run_menu(void)
{
    if (game.menu_choice > 0 && avm_just_pressed(AVM_BUTTON_U))
        --game.menu_choice;
    if (game.menu_choice < 2 && avm_just_pressed(AVM_BUTTON_D))
        ++game.menu_choice;
    if (avm_just_pressed(AVM_BUTTON_A)) {
        if (game.menu_choice == 0) {
            game.description_y = 0;
            game.screen = SELECT_SET;
        } else if (game.menu_choice == 1) {
            game.help_page = 0;
            game.screen = HELP;
        } else {
            game.credits_y = 70;
            game.screen = CREDITS;
        }
    }
    title();
    avm_set_text_font(AVM_FONT_PIXELOIDSANSBOLD);
    TEXT(34, 27, "Select Level");
    TEXT(34, 38, "Help");
    TEXT(34, 49, "Credits");
    avm_draw_filled_rect_white(24, game.menu_choice * 11 + 21, 5, 5);
    avm_draw_sprite_overwrite(game.frame & 0xf8, 57, art_tiles8, T_TANK + DIR_R);
}

void run_credits(void)
{
    int16_t y = game.credits_y;
    avm_set_text_font(AVM_FONT_BR5D);
    TEXT(41, y, "Original Game");
    avm_set_text_font(AVM_FONT_PIXELOIDSANSBOLD);
    TEXT(33, y + 10, "Jim Kindley");
    TEXT(26, y + 20, "JEK Software");
    avm_set_text_font(AVM_FONT_BR5D);
    TEXT(37, y + 40, "Arduboy FX Port");
    avm_set_text_font(AVM_FONT_PIXELOIDSANSBOLD);
    TEXT(28, y + 50, "Peter Brown");
    avm_draw_filled_rect_black(0, 0, 128, 17);
    title();
    if ((game.frame & 1) && --game.credits_y < -50)
        game.credits_y = 79;
    if (avm_just_pressed(AVM_BUTTON_B))
        game.screen = MENU;
}

void run_help(void)
{
    if (game.help_page > 0 && pressed_or_repeated(AVM_BUTTON_L))
        --game.help_page;
    if (game.help_page < HELP_PAGES - 1 && pressed_or_repeated(AVM_BUTTON_R))
        ++game.help_page;
    avm_set_text_font(AVM_FONT_PIXELOIDSANSBOLD);
    TEXT(20, 7, "LaserTank Help");
    avm_draw_filled_rect_white(0, 11, 128, 2);
    if (game.help_page == HELP_PAGES - 1) {
        TEXT(33, 32, "Good Luck!");
        avm_set_text_font(AVM_FONT_BR5D);
        TEXT(34, 41, "Press B to return.");
        avm_draw_sprite_overwrite(game.frame & 0xf8, 57, art_tiles8, T_TANK + DIR_R);
    } else {
        HelpPage const AVM_PROGMEM *help = &help_pages[game.help_page];
        if (help->tiles) {
            uint8_t animation = save.tile_animation ? (game.frame >> 2) & 3 : 0;
            avm_draw_filled_rect_white(93, 18, 35, 35);
            avm_draw_filled_rect_black(94, 19, 33, 33);
            avm_set_sprite(art_tiles8);
            for (uint8_t i = 0; i < 16; ++i)
                avm_draw_overwrite(95 + (i & 3) * 8, 20 + (i >> 2) * 8, help->tiles[i] + animation);
            if (game.help_page == 5)
                avm_draw_overwrite(103, 28, T_TANK + DIR_R);
        }
        avm_set_text_font(AVM_FONT_BR5D);
        avm_draw_text_P(0, 20, help->text);
    }
    uint8_t off = arrow_offset();
    if (game.help_page > 0)
        draw_arrow(-off, -1, DIR_L);
    if (game.help_page < HELP_PAGES - 1)
        draw_arrow(119 + off, -1, DIR_R);
    if (avm_just_pressed(AVM_BUTTON_B))
        game.screen = MENU;
}

void run_set_select(void)
{
    if (save.selected_set > 0 && pressed_or_repeated(AVM_BUTTON_L)) {
        --save.selected_set;
        game.description_y = 0;
    }
    if (save.selected_set < NUM_SETS - 1 && pressed_or_repeated(AVM_BUTTON_R)) {
        ++save.selected_set;
        game.description_y = 0;
    }
    LevelSet const AVM_PROGMEM *set = &level_sets[save.selected_set];
    uint8_t max_y = set->description_lines > 7 ? set->description_lines * 7 - 51 : 0;
    if (game.description_y > 0 && avm_pressed(AVM_BUTTON_U))
        --game.description_y;
    if (game.description_y < max_y && avm_pressed(AVM_BUTTON_D))
        ++game.description_y;
    avm_set_text_font(AVM_FONT_BR5D);
    avm_draw_text_P(0, 19 - game.description_y, set->description);
    avm_draw_filled_rect_black(0, 0, 128, 14);
    avm_draw_filled_rect_white(0, 10, 128, 2);
    avm_set_text_font(AVM_FONT_PIXELOIDSANS);
    center_program(64, 7, set->name);
    uint8_t off = arrow_offset();
    if (save.selected_set > 0)
        draw_arrow(-off, -1, DIR_L);
    if (save.selected_set < NUM_SETS - 1)
        draw_arrow(119 + off, -1, DIR_R);
    if (avm_just_pressed(AVM_BUTTON_A))
        game.screen = SELECT_LEVEL;
    if (avm_just_pressed(AVM_BUTTON_B))
        game.screen = MENU;
}

static void draw_level_name(char const AVM_PROGMEM *name)
{
    char text[40];
    strncpy_P(text, name, sizeof text - 1);
    text[sizeof text - 1] = '\0';
    if (avm_text_width(text) > 117) {
        char *split = strrchr(text, ' ');
        while (split && split > text) {
            *split = '\0';
            if (avm_text_width(text) <= 117) {
                *split = '\n';
                break;
            }
            *split = ' ';
            do { --split; } while (split > text && *split != ' ');
        }
    }
    avm_draw_text(0, 19, text);
}

__attribute__((noinline)) void run_level_select(void)
{
    uint8_t set_index = save.selected_set;
    LevelSet const AVM_PROGMEM *set = &level_sets[set_index];
    uint16_t count = set->count;
    int16_t index = save.selected_level[set_index];
    if (pressed_or_repeated(AVM_BUTTON_U))
        index -= game.repeat_count[DIR_U] < 10 ? 1 : 10;
    if (pressed_or_repeated(AVM_BUTTON_D))
        index += game.repeat_count[DIR_D] < 10 ? 1 : 10;
    if (pressed_or_repeated(AVM_BUTTON_L))
        index -= 100;
    if (pressed_or_repeated(AVM_BUTTON_R))
        index += 100;
    if (index < 0)
        index = 0;
    if ((uint16_t)index >= count)
        index = count - 1;
    save.selected_level[set_index] = index;

    avm_draw_filled_rect_white(0, 9, 128, 2);
    avm_set_text_font(AVM_FONT_PIXELOIDSANS);
    center_program(64, 7, set->name);
    Level const AVM_PROGMEM *level = level_record(set_index, index);
    draw_level_name((char const AVM_PROGMEM *)level_data(level->name));
    avm_set_text_font(AVM_FONT_BR5D);
    uint16_t high_moves = read16(level->high_moves);
    if (high_moves) {
        avm_text_cursor_t cursor = TEXTF(0, 40, "Global HS:  %uM, %uS by ",
                                         (unsigned)high_moves, (unsigned)read16(level->high_shots));
        avm_draw_text_P(cursor.x, 40, (char const AVM_PROGMEM *)level_data(level->high_name));
    }
    avm_text_cursor_t cursor = TEXT(7, 47, "Author:  ");
    avm_draw_text_P(cursor.x, 47, (char const AVM_PROGMEM *)level_data(level->author));
    cursor = TEXT(0, 54, "Difficulty:  ");
    avm_draw_text_P(cursor.x, 54, difficulties[level->difficulty]);
    uint8_t off = arrow_offset();
    if (index > 0)
        draw_arrow(120, 12 - off, DIR_U);
    if ((uint16_t)index < count - 1)
        draw_arrow(120, 46 + off, DIR_D);
    avm_draw_filled_rect_white(0, 56, 128, 1);
    TEXTF(0, 63, "%u/%u", (unsigned)(index + 1), (unsigned)count);
    if (completed(set_index, index))
        TEXT(94, 63, "Completed");

    if (avm_just_pressed(AVM_BUTTON_A)) {
        game.set = set_index;
        game.level = index;
        load_level();
        game.screen = PLAY;
    }
    if (avm_just_pressed(AVM_BUTTON_B))
        game.screen = SELECT_SET;
}

void run_hint(void)
{
    Level const AVM_PROGMEM *record = level_record(game.set, game.level);
    uint8_t lines = record->hint_lines;
    uint16_t max_y = lines > 9 ? (lines - 9) * 7 - 2 : 0;
    if (avm_pressed(AVM_BUTTON_U) && game.hint_y > 0)
        --game.hint_y;
    if (avm_pressed(AVM_BUTTON_D) && game.hint_y < max_y)
        ++game.hint_y;
    avm_set_text_font(AVM_FONT_BR5D);
    avm_draw_text_P(0, 5 - (int16_t)game.hint_y, (char const AVM_PROGMEM *)level_data(record->hint));
    uint8_t off = arrow_offset();
    if (game.hint_y > 0)
        draw_arrow(120, 1 - off, DIR_U);
    if (game.hint_y < max_y)
        draw_arrow(120, 55 + off, DIR_D);
    if (avm_just_pressed(AVM_BUTTON_B)) {
        game.hint_y = 0;
        game.screen = PLAY;
    }
}

static const uint8_t speeds[] = { 7, 4, 2, 1 };
static const AVM_PROGMEM char size_labels[][7] = { "Normal", "Small", "Tiny" };
static const AVM_PROGMEM char speed_labels[][7] = { "Turtle", "Slow", "Normal", "Fast" };
static const AVM_PROGMEM char on_off[][4] = { "Off", "On" };

static void draw_pause(uint8_t speed)
{
    render_level();
    avm_draw_filled_rect_black(64, 0, 64, 64);
    avm_draw_filled_rect_white(64, 0, 1, 64);
    avm_set_text_font(AVM_FONT_BR5D);
    char counts[24];
    snprintf(counts, sizeof counts, "M: %u   S: %u", (unsigned)game.moves, (unsigned)game.shots);
    avm_draw_text(98 - avm_text_width(counts) / 2, 5, counts);
    avm_draw_filled_rect_white(66, 7, 62, 1);
    TEXTF(75, 15, "Undo (%u)", (unsigned)game.can_undo);
    TEXT(75, 22, "Hint");
    TEXT(75, 29, "Exit Level");
    avm_draw_filled_rect_white(66, 31, 62, 1);
    TEXT(75, 39, "Tiles:");
    avm_draw_text_P(104, 39, size_labels[save.tile_size]);
    TEXT(75, 46, "Anim:");
    avm_draw_text_P(104, 46, on_off[save.tile_animation != 0]);
    TEXT(75, 53, "Speed:");
    avm_draw_text_P(104, 53, speed_labels[speed]);
    TEXT(75, 60, "Sound:");
    avm_draw_text_P(104, 60, on_off[save.sound != 0]);
    TEXT(68, 15 + game.pause_choice * 7 + (game.pause_choice >= 3 ? 3 : 0), ">");
}

__attribute__((noinline)) void run_pause(void)
{
    if (game.pause_choice > 0 && pressed_or_repeated(AVM_BUTTON_U))
        --game.pause_choice;
    if (game.pause_choice < 6 && pressed_or_repeated(AVM_BUTTON_D))
        ++game.pause_choice;
    uint8_t speed = 0;
    while (speeds[speed] != save.animation_frames)
        ++speed;
    draw_pause(speed);

    if (avm_just_pressed(AVM_BUTTON_A)) {
        switch (game.pause_choice) {
        case 0:
            undo_action();
            game.screen = PLAY;
            break;
        case 1:
            game.hint_y = 0;
            game.screen = HINT;
            break;
        case 2:
            game.screen = SELECT_LEVEL;
            avm_save(&save, sizeof(save));
            break;
        case 3:
            if (++save.tile_size == NUM_SIZES)
                save.tile_size = 0;
            adjust_camera();
            game.camera_x = game.target_x;
            game.camera_y = game.target_y;
            break;
        case 4: save.tile_animation = !save.tile_animation; break;
        case 5: save.animation_frames = speeds[(speed + 1) & 3]; break;
        case 6:
            save.sound = !save.sound;
            apply_sound_setting();
            break;
        }
        if (game.pause_choice >= 3)
            avm_save(&save, sizeof(save));
        else
            game.pause_choice = 0;
    }
    if (avm_just_pressed(AVM_BUTTON_B)) {
        game.pause_choice = 0;
        game.screen = PLAY;
        game.can_pan = false;
    }
}
