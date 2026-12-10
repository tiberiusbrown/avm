#ifndef LASERTANK_GAME_H
#define LASERTANK_GAME_H

#include <avm.h>

enum {
    BOARD_SIZE = 16,
    BOARD_CELLS = 256,
    NUM_SETS = 4,
    NUM_LEVELS = 2250,
    MAX_MOVING = 15,
    FRAME_RATE = 30,
    DIR_U = 0, DIR_R, DIR_D, DIR_L,
    SIZE_NORMAL = 0, SIZE_SMALL, SIZE_TINY, NUM_SIZES,
};

enum {
    T_DIRT = 0x00, T_FLAG = 0x04, T_WATER_FILL = 0x08, T_ONEWAY = 0x10,
    T_TUNNEL = 0x20, T_ICE = 0x40, T_ICE_CRACKED = 0x44, T_WATER = 0x50,
    T_BLOCK_CRYS = 0x60, T_MIRROR = 0x70, T_MIRROR_ROT = 0x80,
    T_ANTITANK = 0x90, T_ANTITANK_B = 0xa0, T_BLOCK = 0xb4,
    T_BLOCK_MOVE = 0xb8, T_BLOCK_BRICK = 0xbc, T_TANK = 0xdc,
    T_LETTERS = 0xe0, T_NUMBERS = 0xf0,
    T_FIRST_SOLID = T_BLOCK_CRYS, T_FIRST_OPAQUE = T_MIRROR,
};

typedef enum {
    MENU, HELP, CREDITS, SELECT_SET, SELECT_LEVEL, PLAY, PAUSE, HINT,
} Screen;

typedef enum {
    SFX_SHOOT, SFX_MOVE, SFX_VICTORY, SFX_DEFEAT, SFX_TUNNEL,
    SFX_REFLECT, SFX_PUSH, SFX_MOVER, SFX_BREAK,
} Sound;

typedef struct {
    uint8_t floor_low[BOARD_CELLS / 2];
    uint8_t floor_high[BOARD_CELLS / 8];
    uint8_t objects[BOARD_CELLS / 2];
} Board;

typedef struct {
    uint8_t floor[25], objects[14];
} TileFrames;

typedef struct {
    Board board;
    uint16_t moves, shots;
    uint8_t tank_x, tank_y, direction, blocked_tunnel;
    uint8_t occupied[8], last_tunneled[8];
} Undo;

typedef struct {
    uint8_t pos, direction;
} MovingObject;

typedef struct {
    Screen screen;
    uint8_t frame, menu_choice, help_page, pause_choice;
    int8_t credits_y;
    uint8_t description_y;
    uint16_t hint_y;
    uint8_t set;
    uint16_t level;
    uint8_t tank_x, tank_y, direction;
    uint8_t laser_x, laser_y, laser_direction;
    uint8_t animation;
    bool shooting, first_move, in_water, victory, dead, just_moved;
    uint8_t move_direction;
    bool can_pan, panning, pan_used;
    uint32_t b_pressed_time;
    int8_t camera_x, camera_y, target_x, target_y;
    uint8_t repeat_ticks[4], repeat_count[4], repeated_buttons;
    Board board;
    MovingObject moving[MAX_MOVING];
    uint8_t moving_count, tunnel_count[8], occupied[8], last_tunneled[8];
    bool blocked_tunnel;
    uint16_t moves, shots;
    bool can_undo;
    Undo undo;
    bool scan_needed;
} Game;

typedef struct {
    uint8_t selected_set, tile_size, tile_animation, animation_frames, sound;
    uint16_t selected_level[NUM_SETS];
    uint8_t completed[(NUM_LEVELS + 7) / 8];
} Save;

// The level catalog stores 24-bit offsets from the beginning of its asset.
typedef struct {
    uint8_t tiles[3], name[3], author[3], hint[3], high_name[3];
    uint8_t high_moves[2], high_shots[2], hint_lines, difficulty;
} Level;

typedef struct {
    char const AVM_PROGMEM *name, *description;
    uint16_t first, count;
    uint8_t description_lines;
} LevelSet;

extern Game game;
extern Save save;
extern const AVM_PROGMEM LevelSet level_sets[NUM_SETS];
extern const AVM_PROGMEM uint8_t art_tiles4[], art_tiles6[], art_tiles8[], art_arrows[], art_lasers[];
extern char const AVM_PROGMEM *const AVM_PROGMEM difficulties[6];
extern const int8_t direction_x[4], direction_y[4];
extern const AVM_PROGMEM TileFrames tile_frames;

Level const AVM_PROGMEM *level_record(uint8_t set, uint16_t level);
uint8_t const AVM_PROGMEM *level_data(uint8_t const AVM_PROGMEM *offset);
void play_sound(Sound sound);
void apply_sound_setting(void);

static inline uint16_t read16(uint8_t const AVM_PROGMEM *bytes)
{
    return (uint16_t)bytes[0] | (uint16_t)bytes[1] << 8;
}

static inline uint8_t cell(uint8_t x, uint8_t y)
{
    return (uint8_t)(y * BOARD_SIZE + x);
}

uint8_t tile_at(uint8_t index);
uint8_t object_at(uint8_t index);
void set_tile(uint8_t index, uint8_t tile);
void set_object(uint8_t index, uint8_t object);
void board_row(uint8_t row, uint8_t frames[BOARD_SIZE], TileFrames const *palette);
bool solid(uint8_t x, uint8_t y);
bool opaque(uint8_t x, uint8_t y);
uint8_t find_other_tunnel(uint8_t index);

void load_level(void);
void adjust_camera(void);
void save_undo(void);
void undo_action(void);
bool completed(uint8_t set, uint16_t level);
void mark_completed(void);
bool pressed_or_repeated(uint8_t button);
void play(void);
void render_level(void);
void run_menu(void);
void run_help(void);
void run_credits(void);
void run_set_select(void);
void run_level_select(void);
void run_pause(void);
void run_hint(void);

#define TEXT(x, y, text) avm_draw_text_P((x), (y), AVM_PSTR(text))
#define TEXTF(x, y, format, ...) avm_draw_textf_P((x), (y), AVM_PSTR(format), __VA_ARGS__)

#endif
