#ifndef DAZZLE_DASH_GAME_H
#define DAZZLE_DASH_GAME_H

#include <avm.h>

enum {
    FRAME_RATE = 50,
    NUM_MAPS = 12,
    MAX_OBJECTS = 20,
    LEVEL_SELECT_ROWS = 5,
    STARTING_LIVES = 5,
    MAX_HEARTS = 3,
    LEVEL_START_FRAMES = 90,
    TIME_LIMIT_FRAMES = 180 * FRAME_RATE,
    TILE_SIZE = 16,
    PLAYER_X_OFFSET = 8,
    PLAYER_Y_OFFSET = 10,
};

typedef enum {
    MENU, INTRO, LEVEL, PAUSE, GAME_OVER, LEVEL_COMPLETE,
    SCORE_TALLY, VICTORY, LEVEL_SELECT, CONFIRM, CREDITS,
} Screen;

typedef enum {
    TILE_SPIKE = 15,
    TILE_DOOR0 = 156, TILE_DOOR3 = 159,
    TILE_AIR_UP = 177, TILE_AIR_RIGHT, TILE_AIR_LEFT,
    TILE_SPRING, TILE_SPRING_RIGHT, TILE_SPRING_LEFT,
    TILE_PLAYER = 240,
    TILE_EMPTY = 255,
} Tile;

typedef enum {
    OBJ_NONE = 0,
    OBJ_COIN = 1, OBJ_KEY, OBJ_SUPERCOIN,
    OBJ_HEART = 6,
    OBJ_MOB = 8, OBJ_HORN, OBJ_HELM, OBJ_BAT, OBJ_FLY,
} ObjectType;

typedef struct {
    uint8_t type;
    int16_t x, y;
    uint8_t x_offset, y_offset, width, height;
    bool moving_forward;
    uint8_t death_frames;
    int16_t patrol_min, patrol_max;
} Object;

typedef struct {
    uint8_t const AVM_PROGMEM *tiles;
    char const AVM_PROGMEM *name;
    uint8_t const AVM_PROGMEM *background;
    uint8_t width, height;
} Map;

typedef struct {
    Screen screen;
    uint8_t frame;
    uint8_t menu_choice, menu_sprite, menu_sprite_x, credits_y;
    uint8_t pause_choice, level_select_row, level_select_offset;
    uint8_t current_map, lives, hearts, keys, keys_required;
    bool single_level, new_high_score, new_best_time;
    uint16_t score, time_left;
    uint32_t total_score, total_time;
    float px, py, vx, vy;
    float camera_x, camera_y, camera_velocity;
    bool facing_right, moving;
    uint8_t grounded, jump_frames, invincibility, level_start, death_frames;
    Object objects[MAX_OBJECTS];
} Game;

typedef struct {
    uint8_t campaign_active, campaign_map, campaign_lives, sound_on;
    uint32_t campaign_score, campaign_time, high_score, best_time;
    uint16_t map_high_scores[NUM_MAPS], map_best_times[NUM_MAPS];
} Records;

typedef enum {
    SOUND_JUMP, SOUND_MOB_JUMP, SOUND_SPRING, SOUND_COIN, SOUND_SUPERCOIN,
    SOUND_KEY, SOUND_LEVEL_START, SOUND_DAMAGE, SOUND_HEAL, SOUND_DEATH,
    SOUND_LEVEL_COMPLETE, SOUND_TALLY,
} Sound;

extern Game game;
extern Records records;

extern Map const AVM_PROGMEM maps[NUM_MAPS];
extern uint8_t const AVM_PROGMEM art_tiles[], art_objects[], art_player[];
extern uint8_t const AVM_PROGMEM art_key[], art_heart[], art_title[], art_pause[];
extern uint8_t const AVM_PROGMEM font_score[];

void load_level(void);
void update_level(void);
void finish_level(void);
void render(void);
void apply_sound_setting(void);
void play_sound(Sound sound);

#endif
