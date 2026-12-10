#include "game.h"

static void defeat(void)
{
    if (game.victory || game.dead)
        return;
    game.frame = 0;
    game.dead = true;
    play_sound(SFX_DEFEAT);
}

static void victory(void)
{
    if (game.dead || game.victory)
        return;
    game.frame = 0;
    game.victory = true;
    play_sound(SFX_VICTORY);
    mark_completed();
}

static void scan_anti_tank(uint8_t dir)
{
    if (game.shooting || object_at(cell(game.tank_x, game.tank_y)) >= T_FIRST_SOLID)
        return;
    int8_t dx = direction_x[dir];
    int8_t dy = direction_y[dir];
    uint8_t incoming = (dir + 2) & 3;
    uint8_t enemy = T_ANTITANK + incoming * 4;
    uint8_t x = game.tank_x + dx;
    uint8_t y = game.tank_y + dy;
    while (x < BOARD_SIZE && y < BOARD_SIZE) {
        uint8_t i = cell(x, y);
        if (tile_at(i) >= T_FIRST_SOLID)
            break;
        uint8_t object = object_at(i);
        if (object == enemy) {
            game.laser_x = x - dx;
            game.laser_y = y - dy;
            if (game.laser_x == game.tank_x && game.laser_y == game.tank_y)
                defeat();
            game.laser_direction = incoming;
            game.shooting = true;
            play_sound(SFX_SHOOT);
            return;
        }
        if (object >= T_FIRST_SOLID)
            break;
        x += dx;
        y += dy;
    }
}

static void scan_all(void)
{
    scan_anti_tank(DIR_R);
    scan_anti_tank(DIR_L);
    scan_anti_tank(DIR_D);
    scan_anti_tank(DIR_U);
}

static bool tunnel(uint8_t tile)
{
    return tile >= T_TUNNEL && tile < T_ICE;
}

static void move_through_tunnel(void)
{
    uint8_t index = cell(game.tank_x, game.tank_y);
    uint8_t tile = tile_at(index);
    if (!game.just_moved || !tunnel(tile) || object_at(index) >= T_FIRST_SOLID)
        return;
    game.just_moved = false;
    uint8_t exit = find_other_tunnel(index);
    if (exit != index) {
        game.tank_x = exit & 15;
        game.tank_y = exit >> 4;
        play_sound(SFX_TUNNEL);
    } else if (game.tunnel_count[(tile - T_TUNNEL) >> 2] == 1) {
        defeat();
    } else {
        game.blocked_tunnel = true;
    }
}

static void follow_tankmover(void)
{
    uint8_t index = cell(game.tank_x, game.tank_y);
    uint8_t tile = tile_at(index);
    if (tile < T_ONEWAY || tile >= T_TUNNEL || object_at(index) >= T_FIRST_SOLID)
        return;
    uint8_t dir = (tile - T_ONEWAY) >> 2;
    uint8_t x = game.tank_x + direction_x[dir];
    uint8_t y = game.tank_y + direction_y[dir];
    if (!solid(x, y)) {
        game.tank_x = x;
        game.tank_y = y;
        game.just_moved = true;
        game.move_direction = dir;
        move_through_tunnel();
        game.animation = save.animation_frames;
        play_sound(SFX_MOVER);
    }
}

static void update_tank(void)
{
    uint8_t index = cell(game.tank_x, game.tank_y);
    uint8_t tile = tile_at(index);
    move_through_tunnel();
    bool moved = game.just_moved;
    game.just_moved = false;
    if (moved && (tile == T_ICE || tile == T_ICE_CRACKED)) {
        if (tile == T_ICE_CRACKED) {
            set_tile(index, T_WATER);
            game.just_moved = true;
        }
        uint8_t x = game.tank_x + direction_x[game.move_direction];
        uint8_t y = game.tank_y + direction_y[game.move_direction];
        if (!solid(x, y)) {
            scan_all();
            game.tank_x = x;
            game.tank_y = y;
            game.animation = save.animation_frames;
            game.just_moved = true;
        }
    }
    if (tile_at(cell(game.tank_x, game.tank_y)) == T_FLAG)
        victory();
    scan_all();
    follow_tankmover();
    scan_all();
}

static void remove_moving(uint8_t index)
{
    --game.moving_count;
    for (uint8_t i = index; i < game.moving_count; ++i)
        game.moving[i] = game.moving[i + 1];
}

static uint8_t moving_index(uint8_t pos)
{
    for (uint8_t i = 0; i < game.moving_count; ++i) {
        if (game.moving[i].pos == pos)
            return i;
    }
    return MAX_MOVING;
}

static void leave_tunnel(uint8_t from, uint8_t floor)
{
    uint8_t number = (floor - T_TUNNEL) >> 2;
    uint8_t last = game.last_tunneled[number];
    bool full = game.occupied[number] == game.tunnel_count[number];
    if (full && object_at(last) >= T_FIRST_SOLID && tile_at(last) == floor) {
        // A trapped object emerges in the opening just vacated.
        set_object(from, object_at(last));
        set_object(last, T_DIRT);
        play_sound(SFX_TUNNEL);
    } else if (full && game.blocked_tunnel && tile_at(cell(game.tank_x, game.tank_y)) == floor) {
        game.tank_y = from >> 4;
        game.tank_x = from & 15;
        game.just_moved = false;
        game.blocked_tunnel = false;
        play_sound(SFX_TUNNEL);
    } else if (game.occupied[number]) {
        --game.occupied[number];
    }
}

static void move_object(uint8_t index)
{
    MovingObject m = game.moving[index];
    uint8_t from = m.pos;
    uint8_t x = from & 15;
    uint8_t y = from >> 4;
    uint8_t from_floor = tile_at(from);
    uint8_t object = object_at(from);
    bool keep_moving = false;
    if (from_floor == T_ICE_CRACKED) {
        set_tile(from, T_WATER);
        keep_moving = true;
    } else if (from_floor == T_WATER) {
        if (object == T_BLOCK_MOVE)
            set_tile(from, T_WATER_FILL);
        set_object(from, T_DIRT);
        object = T_DIRT;
    }

    uint8_t nx = x + direction_x[m.direction];
    uint8_t ny = y + direction_y[m.direction];
    if (!solid(nx, ny)) {
        uint8_t to = cell(nx, ny);
        uint8_t floor = tile_at(to);
        set_object(to, object);
        set_object(from, T_DIRT);
        if (floor == T_WATER) {
            if (object == T_BLOCK_MOVE)
                set_tile(to, T_WATER_FILL);
            set_object(to, T_DIRT);
        } else if (tunnel(floor)) {
            uint8_t number = (floor - T_TUNNEL) >> 2;
            if (object >= T_FIRST_SOLID)
                ++game.occupied[number];
            uint8_t exit = find_other_tunnel(to);
            if (exit != to) {
                set_object(exit, object);
                set_object(to, T_DIRT);
                play_sound(SFX_TUNNEL);
            }
            game.last_tunneled[number] = exit;
        } else if (floor == T_ICE || floor == T_ICE_CRACKED) {
            m.pos = to;
            keep_moving = true;
        }
        scan_all();

        // The tank can stop an object from sliding another space (Tricks 25).
        if (nx + direction_x[m.direction] == game.tank_x &&
            ny + direction_y[m.direction] == game.tank_y)
            keep_moving = false;
    }
    if (tunnel(from_floor))
        leave_tunnel(from, from_floor);
    if (keep_moving)
        game.moving[index] = m;
    else
        remove_moving(index);
}

static void push_object(uint8_t pos, uint8_t direction)
{
    uint8_t index = moving_index(pos);
    if (index == MAX_MOVING) {
        if (game.moving_count == MAX_MOVING)
            return;
        index = game.moving_count++;
    }
    game.moving[index] = (MovingObject){ pos, direction };
    move_object(index);
    play_sound(SFX_PUSH);
}

static uint8_t reflected_direction(uint8_t mirror, uint8_t laser)
{
    uint8_t angle = (laser - ((mirror >> 2) & 3) - 1) & 3;
    if (angle <= 1)
        return (laser + (angle == 0 ? 3 : 1)) & 3;
    return 4;
}

static void hit_object(uint8_t pos, uint8_t object)
{
    uint8_t dir = game.laser_direction;
    if (object == T_BLOCK_MOVE) {
        push_object(pos, dir);
    } else if (object == T_BLOCK_BRICK) {
        set_tile(pos, T_DIRT);
        play_sound(SFX_BREAK);
    } else if (object >= T_MIRROR && object < T_ANTITANK) {
        uint8_t reflected = reflected_direction(object, dir);
        if (reflected < 4) {
            game.shooting = true;
            game.laser_direction = reflected;
            play_sound(SFX_REFLECT);
        } else if (object >= T_MIRROR_ROT) {
            set_tile(pos, T_MIRROR_ROT + ((object + 4) & 12));
        } else {
            push_object(pos, dir);
        }
    } else if (object >= T_ANTITANK && object < T_ANTITANK_B) {
        uint8_t facing = (object - T_ANTITANK) >> 2;
        if (((facing + 2) & 3) == dir) {
            set_object(pos, T_ANTITANK_B + facing * 4);
            play_sound(SFX_BREAK);
        } else {
            push_object(pos, dir);
        }
    } else if (object >= T_ANTITANK_B && object < T_ANTITANK_B + 16) {
        // Broken anti-tanks can brake on ice (Tricks 81–84).
        uint8_t index = moving_index(pos);
        if (index != MAX_MOVING)
            remove_moving(index);
    }
}

static void advance_laser(void)
{
    if (!game.shooting)
        return;
    // A reflection from a moving mirror gives the laser an extra step.
    // A tick can encounter at most the moving objects on the board.
    for (uint8_t step = 0; step <= MAX_MOVING; ++step) {
        uint8_t dir = game.laser_direction;
        uint8_t x = game.laser_x + direction_x[dir];
        uint8_t y = game.laser_y + direction_y[dir];
        if (x == game.tank_x && y == game.tank_y) {
            defeat();
            return;
        }
        if (x >= BOARD_SIZE || y >= BOARD_SIZE) {
            game.shooting = false;
            game.animation = save.animation_frames;
            game.just_moved = true;
            return;
        }
        game.laser_x = x;
        game.laser_y = y;
        if (!opaque(x, y)) {
            game.animation = save.animation_frames;
            return;
        }
        uint8_t pos = cell(x, y);
        uint8_t object = object_at(pos);
        if (object == T_DIRT)
            object = tile_at(pos);
        if (object >= T_MIRROR && object < T_ANTITANK && moving_index(pos) != MAX_MOVING) {
            uint8_t reflected = reflected_direction(object, dir);
            if (reflected < 4) {
                game.laser_direction = reflected;
                continue;
            }
        }
        game.shooting = false;
        hit_object(pos, object);
        return;
    }
}

static void tick(void)
{
    bool was_shooting = game.shooting;
    bool was_moving = game.moving_count != 0;
    advance_laser();
    for (int8_t i = (int8_t)game.moving_count - 1; i >= 0; --i) {
        uint8_t before = game.moving_count;
        move_object(i);
        if (game.moving_count < before)
            --i;
    }
    if (game.scan_needed || was_shooting || was_moving || game.just_moved)
        scan_all();
    game.scan_needed = false;
    if (game.shooting || was_shooting || game.moving_count || game.just_moved)
        update_tank();

    // Drowning is delayed one tick so a tankmover can pull the tank back out.
    bool water = tile_at(cell(game.tank_x, game.tank_y)) == T_WATER;
    if (water && game.in_water)
        defeat();
    game.in_water = water;
}

static void tank_input(uint8_t dir)
{
    play_sound(SFX_MOVE);
    game.first_move = true;
    if (game.direction != dir) {
        save_undo();
        game.direction = dir;
        update_tank();
        return;
    }
    uint8_t x = game.tank_x + direction_x[dir];
    uint8_t y = game.tank_y + direction_y[dir];
    if (solid(x, y))
        return;
    save_undo();
    game.tank_x = x;
    game.tank_y = y;
    game.just_moved = true;
    game.move_direction = dir;
    game.blocked_tunnel = false;
    ++game.moves;
    update_tank();
}

static void fire(void)
{
    save_undo();
    game.laser_x = game.tank_x;
    game.laser_y = game.tank_y;
    game.laser_direction = game.direction;
    game.shooting = true;
    game.first_move = true;
    ++game.shots;
    play_sound(SFX_SHOOT);
}

static int8_t clamp_camera(int8_t value, int8_t min, int8_t max)
{
    if (value < min)
        return min;
    if (value > max)
        return max;
    return value;
}

static int8_t slide_camera(int8_t value, int8_t target)
{
    if (value < target)
        return value + (target - value + 3) / 4;
    if (value > target)
        return value - (value - target + 3) / 4;
    return value;
}

static void update_camera(void)
{
    if (save.tile_size != SIZE_TINY && game.can_pan && avm_pressed(AVM_BUTTON_B)) {
        uint8_t buttons = avm_buttons();
        if (buttons & AVM_BUTTON_U) game.target_y -= 3;
        if (buttons & AVM_BUTTON_D) game.target_y += 3;
        if (buttons & AVM_BUTTON_L) game.target_x -= 3;
        if (buttons & AVM_BUTTON_R) game.target_x += 3;
        if (buttons & (AVM_BUTTON_U | AVM_BUTTON_D | AVM_BUTTON_L | AVM_BUTTON_R))
            game.panning = game.pan_used = true;
    } else {
        game.panning = false;
        adjust_camera();
    }
    if (save.tile_size == SIZE_NORMAL) {
        int8_t margin = game.panning ? 10 : 0;
        game.target_x = clamp_camera(game.target_x, -margin, margin);
        game.target_y = clamp_camera(game.target_y, -margin, 64 + margin);
    } else if (save.tile_size == SIZE_SMALL) {
        game.target_x = game.panning ? -8 : 0;
        game.target_y = clamp_camera(game.target_y, game.panning ? -8 : 0, game.panning ? 39 : 31);
    }
    game.camera_x = slide_camera(game.camera_x, game.target_x);
    game.camera_y = slide_camera(game.camera_y, game.target_y);
}

static void result_overlay(void)
{
    if ((game.frame & 63) >= 45)
        return;
    uint8_t w = game.victory ? 44 : 94;
    uint8_t h = game.victory ? 15 : 23;
    uint8_t x = 64 - w / 2;
    uint8_t y = 32 - h / 2;
    avm_draw_filled_rect_black(x, y, w, h);
    avm_draw_filled_rect_white(x + 1, y + 1, w - 2, h - 2);
    avm_draw_filled_rect_black(x + 3, y + 3, w - 6, h - 6);
    avm_set_text_font(AVM_FONT_PIXELOIDSANSBOLD);
    if (game.victory) {
        TEXT(46, 36, "Bravo!");
    } else {
        TEXT(21, 32, "YOU ARE DEAD!!!");
        avm_set_text_font(AVM_FONT_BR5D);
        TEXT(21, 40, "A: Undo");
        TEXT(75, 40, "B: Restart");
    }
}

static void handle_result(void)
{
    adjust_camera();
    render_level();
    result_overlay();
    if (game.victory) {
        if (avm_just_pressed(AVM_BUTTON_B)) {
            game.screen = SELECT_LEVEL;
        } else if (avm_just_pressed(AVM_BUTTON_A)) {
            if (game.level + 1 >= level_sets[game.set].count) {
                game.screen = SELECT_LEVEL;
            } else {
                ++game.level;
                save.selected_level[game.set] = game.level;
                load_level();
            }
        }
    } else if (avm_just_pressed(AVM_BUTTON_B)) {
        load_level();
    } else if (avm_just_pressed(AVM_BUTTON_A)) {
        if (game.can_undo)
            undo_action();
        else
            load_level();
    }
}

__attribute__((noinline)) void play(void)
{
    if (game.dead || game.victory) {
        handle_result();
        return;
    }

    if (game.animation)
        --game.animation;
    if (!game.animation)
        tick();
    bool busy = game.in_water || game.shooting || game.moving_count || game.just_moved;
    if (!busy && !game.dead && !game.victory && !avm_pressed(AVM_BUTTON_B)) {
        if (avm_just_pressed(AVM_BUTTON_A))
            fire();
        else if (pressed_or_repeated(AVM_BUTTON_U))
            tank_input(DIR_U);
        else if (pressed_or_repeated(AVM_BUTTON_R))
            tank_input(DIR_R);
        else if (pressed_or_repeated(AVM_BUTTON_D))
            tank_input(DIR_D);
        else if (pressed_or_repeated(AVM_BUTTON_L))
            tank_input(DIR_L);
    }
    if (avm_just_pressed(AVM_BUTTON_B)) {
        game.can_pan = true;
        game.pan_used = false;
        game.b_pressed_time = avm_millis32();
        if (save.tile_size == SIZE_TINY) {
            game.can_pan = false;
            game.screen = PAUSE;
        }
    }
    update_camera();
    render_level();
    if (avm_just_released(AVM_BUTTON_B)) {
        if (game.can_pan && !game.pan_used && avm_millis32() - game.b_pressed_time < 300)
            game.screen = PAUSE;
        game.can_pan = false;
    }
}
