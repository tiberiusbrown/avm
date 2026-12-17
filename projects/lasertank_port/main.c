#include "game.h"

Game game;
Save save = {
    .tile_animation = true, .animation_frames = 2, .sound = true,
};

static const uint8_t direction_buttons[] = {
    AVM_BUTTON_U, AVM_BUTTON_R, AVM_BUTTON_D, AVM_BUTTON_L,
};

static void update_button_repeat(void)
{
    uint8_t buttons = avm_buttons();
    game.repeated_buttons = 0;
    for (uint8_t i = 0; i < 4; ++i) {
        uint8_t button = direction_buttons[i];
        if (!(buttons & button)) {
            game.repeat_ticks[i] = 12;
            game.repeat_count[i] = 0;
        } else {
            if (!game.repeat_ticks[i]) {
                game.repeat_ticks[i] = 4;
                if (game.repeat_count[i] < UINT8_MAX)
                    ++game.repeat_count[i];
                game.repeated_buttons |= button;
            }
            --game.repeat_ticks[i];
        }
    }
}

bool pressed_or_repeated(uint8_t button)
{
    return avm_just_pressed(button) || (game.repeated_buttons & button);
}

bool completed(uint8_t set, uint16_t level)
{
    uint16_t index = level_sets[set].first + level;
    return (save.completed[index >> 3] & (1u << (index & 7))) != 0;
}

void mark_completed(void)
{
    if (completed(game.set, game.level))
        return;
    uint16_t index = level_sets[game.set].first + game.level;
    save.completed[index >> 3] |= 1u << (index & 7);
    avm_save(&save, sizeof(save));
}

__attribute__((preserve_none)) void setup(void)
{
    avm_set_frame_rate(FRAME_RATE);
    avm_load(&save, sizeof(save));
    if (save.selected_set >= NUM_SETS)
        save.selected_set = 0;
    if (save.tile_size >= NUM_SIZES)
        save.tile_size = SIZE_NORMAL;
    uint8_t frames = save.animation_frames;
    if (frames != 1 && frames != 2 && frames != 4 && frames != 7)
        save.animation_frames = 2;
    for (uint8_t i = 0; i < NUM_SETS; ++i) {
        if (save.selected_level[i] >= level_sets[i].count)
            save.selected_level[i] = 0;
    }
    for (uint8_t i = 0; i < 4; ++i)
        game.repeat_ticks[i] = 12;
    apply_sound_setting();
}

__attribute__((noinline, preserve_none)) void loop(void)
{
    avm_wait_frame();
    avm_poll_buttons();
    update_button_repeat();
    avm_set_text_mode(AVM_TEXT_WHITE_TRANSPARENT);
    switch (game.screen) {
    case MENU: run_menu(); break;
    case HELP: run_help(); break;
    case CREDITS: run_credits(); break;
    case SELECT_SET: run_set_select(); break;
    case SELECT_LEVEL: run_level_select(); break;
    case PLAY: play(); break;
    case PAUSE: run_pause(); break;
    case HINT: run_hint(); break;
    }
    ++game.frame;
    avm_display(AVM_CLEAR_BUFFER);
}
