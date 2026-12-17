#include "game.h"

#include <math.h>
#include <string.h>

enum {
    PLAYER_HALF_WIDTH = 7,
    PLAYER_HALF_HEIGHT = 6,
    JUMP_FRAMES = 15,
    GROUNDED_FRAMES = 5,
    INVINCIBILITY_FRAMES = 75,
    MOB_DEATH_FRAMES = 20,
    DEATH_JUMP_FRAMES = 70,
    DEATH_TOTAL_FRAMES = 100,
};

static const float max_vx = 4.0f;
static const float max_vy = 6.0f;
static const float gravity = 0.2f;

static float clamp(float value, float lo, float hi)
{
    if (value < lo)
        return lo;
    if (value > hi)
        return hi;
    return value;
}

static uint8_t tile_at(Map const AVM_PROGMEM *map, uint8_t x, uint8_t y)
{
    return map->tiles[(uint16_t)y * map->width + x];
}

static bool tile_is_solid(uint8_t tile, bool bottom)
{
    return tile < 64 || (bottom && tile < 96) ||
        (tile >= 176 && tile < TILE_PLAYER && (tile & 15) >= 8);
}

static bool mob_solid(Map const AVM_PROGMEM *map, int16_t x, int16_t y, bool bottom)
{
    if (x < 0 || x >= map->width * TILE_SIZE)
        return true;
    if (y < 0 || y >= map->height * TILE_SIZE)
        return false;
    return tile_is_solid(tile_at(map, x / TILE_SIZE, y / TILE_SIZE), bottom);
}

static void spawn_object(Map const AVM_PROGMEM *map, uint8_t tx, uint8_t ty,
                         uint8_t type, uint8_t *count)
{
    if (*count >= MAX_OBJECTS)
        return;
    Object object = { .type = type, .x = tx * TILE_SIZE, .y = ty * TILE_SIZE };
    switch (type) {
    case OBJ_COIN:
    case OBJ_SUPERCOIN:
        object.x_offset = object.y_offset = 3;
        object.width = object.height = 10;
        break;
    case OBJ_KEY:
        object.x_offset = 2;
        object.y_offset = 4;
        object.width = 12;
        object.height = 8;
        break;
    case OBJ_HEART:
        object.x_offset = 2;
        object.y_offset = 3;
        object.width = 12;
        object.height = 10;
        break;
    case OBJ_MOB:
    case OBJ_HORN:
    case OBJ_HELM: {
        object.x_offset = type == OBJ_HELM ? 2 : 3;
        object.y_offset = type == OBJ_HELM ? 3 : 5;
        object.width = TILE_SIZE - 2 * object.x_offset;
        object.height = TILE_SIZE - object.y_offset;
        int16_t left = object.x + object.x_offset - 1;
        int16_t right = object.x + object.x_offset + object.width + 1;
        int16_t center = object.y + 8;
        int16_t floor = object.y + TILE_SIZE;
        while (!mob_solid(map, left, center, false) && mob_solid(map, left, floor, true))
            left -= TILE_SIZE;
        while (!mob_solid(map, right, center, false) && mob_solid(map, right, floor, true))
            right += TILE_SIZE;
        object.patrol_min = left + 18 - 2 * object.x_offset;
        object.patrol_max = right - 34 + 2 * object.x_offset;
        break;
    }
    case OBJ_BAT:
        object.x_offset = 1;
        object.y_offset = 4;
        object.width = 14;
        object.height = 9;
        object.patrol_min = object.x;
        object.patrol_max = object.x + 3 * TILE_SIZE;
        object.x += ((tx * 37 + ty * 23) & 15) * 3;
        break;
    case OBJ_FLY:
        object.x_offset = object.y_offset = 2;
        object.width = 12;
        object.height = 14;
        object.patrol_min = object.y;
        object.patrol_max = object.y + 3 * TILE_SIZE;
        object.y += ((tx * 37 + ty * 23) & 15) * 3;
        break;
    default:
        return;
    }
    object.moving_forward = true;
    game.objects[(*count)++] = object;
}

static const AVM_PROGMEM uint8_t wind_objects[][3] = {
    { 9, 5, OBJ_MOB }, { 14, 3, OBJ_COIN }, { 14, 6, OBJ_MOB },
    { 19, 6, OBJ_MOB }, { 26, 6, OBJ_MOB }, { 26, 4, OBJ_COIN },
    { 28, 6, OBJ_MOB }, { 18, 1, OBJ_COIN }, { 30, 1, OBJ_HEART },
    { 21, 3, OBJ_COIN }, { 36, 6, OBJ_HELM }, { 44, 3, OBJ_MOB },
    { 52, 1, OBJ_SUPERCOIN }, { 52, 6, OBJ_HORN }, { 60, 2, OBJ_COIN },
};

void load_level(void)
{
    Map const AVM_PROGMEM *map = &maps[game.current_map];
    game.facing_right = true;
    game.moving = false;
    game.keys = 0;
    game.keys_required = 0;
    game.invincibility = INVINCIBILITY_FRAMES;
    game.jump_frames = 0;
    game.vx = game.vy = 0.0f;
    game.level_start = LEVEL_START_FRAMES;
    game.death_frames = 0;
    game.screen = LEVEL;
    game.score = 0;
    game.hearts = MAX_HEARTS;
    game.time_left = TIME_LIMIT_FRAMES;
    game.grounded = 1;
    memset(game.objects, 0, sizeof game.objects);

    uint8_t count = 0;
    for (uint8_t y = 0; y < map->height; ++y) {
        for (uint8_t x = 0; x < map->width; ++x) {
            uint8_t tile = tile_at(map, x, y);
            if (tile == TILE_PLAYER) {
                game.px = x * TILE_SIZE + PLAYER_X_OFFSET;
                game.py = y * TILE_SIZE + PLAYER_Y_OFFSET;
                game.camera_x = clamp(game.px - 56.0f, 0.0f, map->width * TILE_SIZE - 129);
                game.camera_y = clamp(game.py - 28.0f, 0.0f, map->height * TILE_SIZE - 65);
                game.camera_velocity = 0.0f;
            } else if (tile >= TILE_DOOR0 && tile <= TILE_DOOR3) {
                game.keys_required = tile - TILE_DOOR0;
            } else if (tile > TILE_PLAYER && tile <= TILE_PLAYER + OBJ_FLY) {
                spawn_object(map, x, y, tile - TILE_PLAYER, &count);
            }
        }
    }
    // Easy Breezy places these objects on tiles that already contain wind.
    if (map->width == 64 && map->height == 8) {
        for (uint8_t i = 0; i < sizeof wind_objects / sizeof wind_objects[0]; ++i)
            spawn_object(map, wind_objects[i][0], wind_objects[i][1], wind_objects[i][2], &count);
    }
    play_sound(SOUND_LEVEL_START);
}

static void player_death(void)
{
    if (game.death_frames)
        return;
    game.death_frames = DEATH_TOTAL_FRAMES;
    if (!game.single_level) {
        records.campaign_map = game.current_map;
        records.campaign_lives = game.lives - 1;
        records.campaign_score = game.total_score;
        records.campaign_time = game.total_time;
        records.campaign_active = records.campaign_lives > 0;
        avm_save(&records, sizeof(records));
    }
    play_sound(SOUND_DEATH);
}

static void take_damage(void)
{
    if (game.invincibility || game.death_frames)
        return;
    if (--game.hearts == 0) {
        player_death();
        return;
    }
    game.invincibility = INVINCIBILITY_FRAMES;
    game.vy = -1.5f;
    game.vx = game.facing_right ? -1.5f : 1.5f;
    play_sound(SOUND_DAMAGE);
}

static bool player_solid(Map const AVM_PROGMEM *map, float x, float y, bool bottom)
{
    if (x < 0.0f)
        return true;
    if (y < 0.0f)
        return false;
    if (x >= map->width * TILE_SIZE)
        return true;
    if (y >= map->height * TILE_SIZE)
        return false;
    uint8_t tile = tile_at(map, (uint16_t)x / TILE_SIZE, (uint16_t)y / TILE_SIZE);
    if (tile == TILE_SPIKE)
        take_damage();
    return tile_is_solid(tile, bottom);
}

static void resolve_collision(Map const AVM_PROGMEM *map)
{
    const int side = PLAYER_HALF_WIDTH;
    const int top = PLAYER_HALF_HEIGHT;
    if (game.vx < 0.0f &&
        (player_solid(map, game.px - side, game.py - (top - 1), false) ||
         player_solid(map, game.px - side, game.py + (top - 1), false))) {
        float depth = TILE_SIZE - fmodf(game.px - (side - 0.1f - TILE_SIZE), TILE_SIZE);
        if (depth <= max_vx)
            game.px += depth;
    } else if (game.vx > 0.0f &&
        (player_solid(map, game.px + side, game.py - (top - 1), false) ||
         player_solid(map, game.px + side, game.py + (top - 1), false))) {
        float depth = fmodf(game.px + (side - 0.1f), TILE_SIZE);
        if (depth <= max_vx)
            game.px -= depth;
    }

    if (game.vy < 0.0f &&
        (player_solid(map, game.px - (side - 1), game.py - top, false) ||
         player_solid(map, game.px + (side - 1), game.py - top, false))) {
        float depth = TILE_SIZE - fmodf(game.py - (top - 0.1f - TILE_SIZE), TILE_SIZE);
        if (depth <= max_vy) {
            game.vy = 0.0f;
            game.jump_frames = 0;
            game.py += depth;
        }
    } else if (game.vy > 0.0f &&
        (player_solid(map, game.px - (side - 1), game.py + top, true) ||
         player_solid(map, game.px + (side - 1), game.py + top, true))) {
        float depth = fmodf(game.py + (top - 0.1f), TILE_SIZE);
        if (depth <= max_vy) {
            game.vy = 0.0f;
            game.py -= depth;
            game.grounded = GROUNDED_FRAMES;
        }
    }
}

static void patrol(Object *object)
{
    int16_t *position = object->type == OBJ_FLY ? &object->y : &object->x;
    if (object->moving_forward) {
        if (++*position > object->patrol_max) {
            *position = object->patrol_max;
            object->moving_forward = false;
        }
    } else if (--*position < object->patrol_min) {
        *position = object->patrol_min;
        object->moving_forward = true;
    }
}

static bool touch_object(Object *object, bool bounced)
{
    switch (object->type) {
    case OBJ_COIN: game.score += 500; play_sound(SOUND_COIN); break;
    case OBJ_KEY: ++game.keys; play_sound(SOUND_KEY); break;
    case OBJ_SUPERCOIN: game.score += 5000; play_sound(SOUND_SUPERCOIN); break;
    case OBJ_HEART:
        if (game.lives < 99)
            ++game.lives;
        play_sound(SOUND_HEAL);
        break;
    default:
        if (object->death_frames)
            return false;
        if (object->type == OBJ_HORN || game.py > object->y + object->y_offset + 4 ||
            game.vy <= 0.0f) {
            take_damage();
        } else if (!bounced) {
            game.py -= game.vy;
            if (object->type == OBJ_HELM) {
                object->type = OBJ_MOB;
            } else {
                object->death_frames = MOB_DEATH_FRAMES;
                game.score += 1000;
            }
            return true;
        }
        return false;
    }
    object->type = OBJ_NONE;
    return false;
}

static void update_objects(void)
{
    int16_t left = (int16_t)roundf(game.px) - PLAYER_X_OFFSET + 1;
    int16_t top = (int16_t)roundf(game.py) - PLAYER_Y_OFFSET + 1;
    int16_t right = left + PLAYER_HALF_WIDTH * 2 - 1;
    int16_t bottom = top + PLAYER_HALF_HEIGHT * 2 - 1;
    bool bounced = false;
    for (uint8_t i = 0; i < MAX_OBJECTS; ++i) {
        Object *object = &game.objects[i];
        if (object->type == OBJ_NONE)
            continue;
        if (object->type >= OBJ_MOB && (game.frame & 1)) {
            if (object->death_frames) {
                if (--object->death_frames == 0)
                    object->type = OBJ_NONE;
                continue;
            }
            patrol(object);
        }

        int16_t x = object->x + object->x_offset;
        // ABC uses the horizontal inset on both axes for this overlap test.
        int16_t y = object->y + object->x_offset;
        if (right >= x && bottom >= y && left < x + object->width &&
            top < y + object->height) {
            if (touch_object(object, bounced))
                bounced = true;
        }
    }
    if (bounced) {
        game.vy = -2.0f;
        game.jump_frames = JUMP_FRAMES;
        play_sound(SOUND_MOB_JUMP);
    }
}

static void update_camera(Map const AVM_PROGMEM *map)
{
    float target_x = game.px - 64.0f + game.vx * 25.0f;
    target_x += game.facing_right ? 8.0f : -8.0f;

    float target_y = game.py - 28.0f;
    float dy = target_y - game.camera_y;
    if (dy > 7.0f)
        target_y -= 7.0f;
    else if (dy < -7.0f)
        target_y += 7.0f;
    else
        target_y = game.camera_y;
    if (avm_pressed(AVM_BUTTON_U))
        target_y -= 22.0f;
    if (avm_pressed(AVM_BUTTON_D))
        target_y += 24.0f;

    target_x = clamp(target_x, 0.0f, map->width * TILE_SIZE - 129);
    target_y = clamp(target_y, 0.0f, map->height * TILE_SIZE - 65);
    game.camera_y += (target_y - game.camera_y) * 0.2f;
    float acceleration = (target_x - game.camera_x) * 625.0f - game.camera_velocity * 50.0f;
    game.camera_x += game.camera_velocity * 0.004f;
    game.camera_velocity += acceleration * 0.004f;
}

static float player_input(void)
{
    float move = game.grounded ? 0.25f : 0.125f;
    float acceleration = 0.0f;
    game.moving = game.vx < -0.3f || game.vx > 0.3f;
    if (avm_pressed(AVM_BUTTON_L)) {
        acceleration -= move;
        if (game.vx < -max_vx && acceleration < 0)
            acceleration = 0.0f;
        game.facing_right = false;
        game.moving = true;
    }
    if (avm_pressed(AVM_BUTTON_R)) {
        acceleration += move;
        if (game.vx > max_vx && acceleration > 0)
            acceleration = 0.0f;
        game.facing_right = true;
        game.moving = true;
    }
    if (game.grounded && avm_just_pressed(AVM_BUTTON_A)) {
        game.jump_frames = JUMP_FRAMES;
        play_sound(SOUND_JUMP);
    }
    if (!avm_pressed(AVM_BUTTON_A)) {
        game.jump_frames = 0;
    } else if (game.jump_frames) {
        --game.jump_frames;
        game.vy = (game.vx < -1.7f || game.vx > 1.7f) ? -2.3f : -1.9f;
    }
    return acceleration;
}

static bool apply_tile_effect(Map const AVM_PROGMEM *map)
{
    if (game.px < 0 || game.py < 0 ||
        game.px >= map->width * TILE_SIZE || game.py >= map->height * TILE_SIZE)
        return false;
    uint8_t tile = tile_at(map, (uint16_t)game.px / TILE_SIZE, (uint16_t)game.py / TILE_SIZE);
    switch (tile) {
    case TILE_AIR_UP: game.vy += (-1.5f - game.vy) * 0.25f; break;
    case TILE_AIR_RIGHT: game.vx += (1.5f - game.vx) * 0.25f; break;
    case TILE_AIR_LEFT: game.vx += (-1.5f - game.vx) * 0.25f; break;
    case TILE_SPRING: game.vy = -5.2f; play_sound(SOUND_SPRING); break;
    case TILE_SPRING_RIGHT: game.vx = 3.6f; play_sound(SOUND_SPRING); break;
    case TILE_SPRING_LEFT: game.vx = -3.6f; play_sound(SOUND_SPRING); break;
    default:
        if (tile >= TILE_DOOR0 && tile <= TILE_DOOR3 && game.grounded &&
            game.keys >= tile - TILE_DOOR0) {
            finish_level();
            return true;
        }
        break;
    }
    return false;
}

static bool update_death(void)
{
    game.vx = 0.0f;
    game.vy += gravity;
    if (--game.death_frames == 0) {
        if (!game.single_level)
            --game.lives;
        game.score = 0;
        game.time_left = 0;
        game.frame = 0;
        game.screen = game.lives ? INTRO : GAME_OVER;
        return true;
    }
    if (game.death_frames > DEATH_JUMP_FRAMES)
        game.vy = 0.0f;
    else if (game.death_frames == DEATH_JUMP_FRAMES)
        game.vy = -3.25f;
    return false;
}

__attribute__((noinline)) void update_level(void)
{
    Map const AVM_PROGMEM *map = &maps[game.current_map];
    if (game.death_frames) {
        if (update_death())
            return;
    } else {
        float acceleration = player_input();
        if (apply_tile_effect(map))
            return;
        acceleration -= (game.grounded ? 0.15f : 0.05f) * game.vx;
        game.vx += acceleration;
        game.vy += gravity;
    }
    game.vx = clamp(game.vx, -max_vx, max_vx);
    game.vy = clamp(game.vy, -max_vy, max_vy);
    game.px = clamp(game.px + game.vx, PLAYER_HALF_WIDTH, map->width * TILE_SIZE - PLAYER_HALF_WIDTH);
    game.py += game.vy;
    if (game.grounded)
        --game.grounded;

    if (!game.death_frames) {
        resolve_collision(map);
        update_objects();
        update_camera(map);
        if (--game.time_left == 0)
            player_death();
    }
    if (game.invincibility)
        --game.invincibility;
    if (game.py > map->height * TILE_SIZE)
        player_death();
    if (game.level_start)
        --game.level_start;
    if (avm_just_pressed(AVM_BUTTON_B)) {
        game.pause_choice = 0;
        game.screen = PAUSE;
    }
}
