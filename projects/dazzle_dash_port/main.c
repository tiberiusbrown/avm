#include "game.h"

Game game;
Records records = { .sound_on = true };

static void main_menu(void)
{
    game.screen = MENU;
}

static void begin_game(uint8_t map, bool single_level)
{
    game.current_map = map;
    game.single_level = single_level;
    game.lives = single_level ? 99 : STARTING_LIVES;
    game.total_score = 0;
    game.total_time = 0;
    game.score = 0;
    game.time_left = 0;
    game.screen = INTRO;
}

static void toggle_sound(void)
{
    records.sound_on = !records.sound_on;
    apply_sound_setting();
    avm_save(&records, sizeof(records));
}

static void update_menu(void)
{
    if ((game.frame & 1) && ++game.menu_sprite_x > 160) {
        if (++game.menu_sprite > 11)
            game.menu_sprite = 8;
        game.menu_sprite_x = 0;
    }

    if (avm_just_pressed(AVM_BUTTON_A)) {
        switch (game.menu_choice) {
        case 0:
            begin_game(0, false);
            if (records.campaign_active) {
                game.current_map = records.campaign_map;
                game.lives = records.campaign_lives;
                game.total_score = records.campaign_score;
                game.total_time = records.campaign_time;
            }
            break;
        case 1:
            game.level_select_row = 0;
            game.level_select_offset = 0;
            game.frame = 0;
            game.screen = LEVEL_SELECT;
            break;
        case 2:
            toggle_sound();
            break;
        case 3:
            game.frame = 0;
            game.credits_y = 0;
            game.screen = CREDITS;
            break;
        }
    }
    if (avm_just_pressed(AVM_BUTTON_U) && game.menu_choice > 0)
        --game.menu_choice;
    if (avm_just_pressed(AVM_BUTTON_D) && game.menu_choice < 3)
        ++game.menu_choice;
}

static void update_level_select(void)
{
    if (avm_just_pressed(AVM_BUTTON_U)) {
        if (game.level_select_row > 0)
            --game.level_select_row;
        else if (game.level_select_offset > 0)
            --game.level_select_offset;
        game.frame = 0;
    } else if (avm_just_pressed(AVM_BUTTON_D)) {
        if (game.level_select_row < LEVEL_SELECT_ROWS - 1)
            ++game.level_select_row;
        else if (game.level_select_offset < NUM_MAPS - LEVEL_SELECT_ROWS)
            ++game.level_select_offset;
        game.frame = 0;
    } else if (avm_just_pressed(AVM_BUTTON_B)) {
        main_menu();
    } else if (avm_just_pressed(AVM_BUTTON_A)) {
        begin_game(game.level_select_row + game.level_select_offset, true);
    }
}

static void update_pause(void)
{
    if (avm_just_pressed(AVM_BUTTON_U) && game.pause_choice > 0) {
        --game.pause_choice;
    } else if (avm_just_pressed(AVM_BUTTON_D) && game.pause_choice < 3) {
        ++game.pause_choice;
    } else if (avm_just_pressed(AVM_BUTTON_A)) {
        switch (game.pause_choice) {
        case 0: game.screen = LEVEL; break;
        case 1: toggle_sound(); break;
        case 2: main_menu(); break;
        case 3:
            if (game.single_level)
                begin_game(game.current_map, true);
            else {
                game.pause_choice = 0;
                game.screen = CONFIRM;
            }
            break;
        }
    } else if (avm_just_pressed(AVM_BUTTON_B)) {
        game.screen = LEVEL;
    }
}

static void update_confirm(void)
{
    if (avm_just_pressed(AVM_BUTTON_U)) {
        game.pause_choice = 0;
    } else if (avm_just_pressed(AVM_BUTTON_D)) {
        game.pause_choice = 1;
    } else if (avm_just_pressed(AVM_BUTTON_A)) {
        if (game.pause_choice == 0) {
            game.screen = LEVEL;
        } else {
            records.campaign_active = false;
            avm_save(&records, sizeof(records));
            main_menu();
        }
    } else if (avm_just_pressed(AVM_BUTTON_B)) {
        game.pause_choice = 3;
        game.screen = PAUSE;
    }
}

void finish_level(void)
{
    game.screen = LEVEL_COMPLETE;
    game.frame = 0;
    game.moving = false;

    uint8_t map = game.current_map;
    uint16_t time_taken = TIME_LIMIT_FRAMES - game.time_left;
    uint16_t map_score = game.score + game.time_left;
    game.total_time += time_taken;
    game.new_best_time = records.map_best_times[map] == 0 ||
        time_taken < records.map_best_times[map];
    game.new_high_score = map_score > records.map_high_scores[map];
    if (game.new_best_time)
        records.map_best_times[map] = time_taken;
    if (game.new_high_score)
        records.map_high_scores[map] = map_score;

    if (!game.single_level) {
        records.campaign_map = map + 1;
        records.campaign_lives = game.lives;
        records.campaign_score = game.total_score + map_score;
        records.campaign_time = game.total_time;
        records.campaign_active = records.campaign_map < NUM_MAPS;
    }
    avm_save(&records, sizeof(records));
    play_sound(SOUND_LEVEL_COMPLETE);
}

static void finish_campaign(void)
{
    game.new_high_score = game.total_score > records.high_score;
    game.new_best_time = records.best_time == 0 || game.total_time < records.best_time;
    if (game.new_high_score)
        records.high_score = game.total_score;
    if (game.new_best_time)
        records.best_time = game.total_time;
    records.campaign_active = false;
    avm_save(&records, sizeof(records));
    game.screen = VICTORY;
}

static void update_score_tally(void)
{
    uint16_t transfer = 0;
    if (game.score > 0) {
        transfer = game.score < 197 ? game.score : 197;
        game.score -= transfer;
    } else if (game.time_left > 0) {
        transfer = game.time_left < 117 ? game.time_left : 117;
        game.time_left -= transfer;
    }
    game.total_score += transfer;
    if (transfer && (game.frame & 3) == 0)
        play_sound(SOUND_TALLY);

    if (avm_just_pressed(AVM_BUTTON_A)) {
        game.total_score += game.score;
        game.total_score += game.time_left;
        if (game.single_level) {
            game.frame = 0;
            game.screen = LEVEL_SELECT;
        } else if (game.current_map < NUM_MAPS) {
            load_level();
        } else {
            finish_campaign();
        }
    } else if (avm_just_pressed(AVM_BUTTON_B)) {
        main_menu();
    }
}

static void update(void)
{
    switch (game.screen) {
    case MENU: update_menu(); break;
    case LEVEL: update_level(); break;
    case LEVEL_SELECT: update_level_select(); break;
    case SCORE_TALLY: update_score_tally(); break;
    case PAUSE: update_pause(); return;
    case CONFIRM: update_confirm(); return;
    case INTRO:
        if (avm_just_pressed(AVM_BUTTON_A)) {
            if (game.time_left)
                game.screen = SCORE_TALLY;
            else
                load_level();
        } else if (avm_just_pressed(AVM_BUTTON_B)) {
            main_menu();
        }
        break;
    case LEVEL_COMPLETE:
        if (game.frame == 80) {
            ++game.current_map;
            game.screen = INTRO;
            game.frame = 0;
        }
        break;
    case GAME_OVER:
    case VICTORY:
        if (avm_just_pressed(AVM_BUTTON_B))
            main_menu();
        break;
    case CREDITS:
        if (avm_just_pressed(AVM_BUTTON_B))
            main_menu();
        if ((game.frame & 3) == 0 && ++game.credits_y == 140)
            game.credits_y = 0;
        break;
    }
    ++game.frame;
}

__attribute__((preserve_none)) void setup(void)
{
    avm_set_frame_rate(FRAME_RATE);
    avm_load(&records, sizeof(records));
    if (records.campaign_map >= NUM_MAPS || records.campaign_lives == 0)
        records.campaign_active = false;
    apply_sound_setting();
    game.menu_sprite = 8;
}

__attribute__((noinline, preserve_none)) void loop(void)
{
    avm_wait_frame();
    avm_poll_buttons();
    update();
    render();
    avm_display(AVM_CLEAR_BUFFER);
}
