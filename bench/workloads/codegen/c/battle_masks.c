#include <stdint.h>

struct __attribute__((packed)) Unit {
    uint8_t x, y, reach;
    uint16_t health, power, armor;
};

static const struct Unit enemy_units[8] = {
    {0, 2, 2,  92, 135, 24}, {1, 7, 3, 144,  89, 63},
    {3, 0, 1,  48, 117, 48}, {4, 4, 4, 225, 150, 75},
    {5, 2, 2, 385,  95, 32}, {6, 1, 4, 106, 204, 51},
    {7, 6, 1,  72, 157, 67}, {2, 5, 3, 155, 165, 45},
};

static const struct Unit party_units[8] = {
    {2, 2, 2, 125, 163,  58}, {5, 5, 3,  82, 190, 62},
    {6, 0, 1, 119, 140,  44}, {5, 4, 2, 204, 206, 93},
    {1, 1, 4,  99, 129,  33}, {4, 5, 2, 265, 152, 115},
    {7, 4, 1, 173, 182,  49}, {7, 5, 3, 115, 159, 56},
};

static const volatile struct {
    uint8_t enemies, party;
} masks[] = {
    {0x45, 0x2a}, {0xff, 0xff}, {0, 0xff}, {0xff, 0},
    {0x80, 0x80}, {0x81, 0x08}, {0x18, 0x80},
};

static volatile uint16_t battle_masks_result;

static inline uint16_t strike(const struct Unit *attacker, const struct Unit *target)
{
    if (attacker->power <= target->armor)
        return 0;
    uint16_t damage = attacker->power - target->armor;
    return damage + (damage >= target->health ? 180u : 0u);
}

// Penalize movement to the nearest hero and compare each side's best strike.
__attribute__((noinline)) static uint16_t score_position(uint8_t enemies, uint8_t party_mask)
{
    uint16_t position = 2048;
    uint16_t best_enemy = 0;
    uint16_t best_party = 0;
    uint8_t enemy = 0;
    for (; enemies; enemies >>= 1, ++enemy) {
        if (!(enemies & 1))
            continue;

        const struct Unit *foe = &enemy_units[enemy];
        uint16_t nearest = 16;
        uint8_t hero = 0;
        for (uint8_t heroes = party_mask; heroes; heroes >>= 1, ++hero) {
            if (!(heroes & 1))
                continue;

            const struct Unit *ally = &party_units[hero];
            uint16_t dx = foe->x > ally->x ? foe->x - ally->x : ally->x - foe->x;
            uint16_t dy = foe->y > ally->y ? foe->y - ally->y : ally->y - foe->y;
            uint16_t distance = dx + dy;
            if (distance < nearest)
                nearest = distance;

            if (distance <= foe->reach) {
                uint16_t value = strike(foe, ally);
                if (value > best_enemy)
                    best_enemy = value;
            }
            if (distance <= ally->reach) {
                uint16_t value = strike(ally, foe);
                if (value > best_party)
                    best_party = value;
            }
        }
        position -= 3u * nearest;
    }
    return position + best_enemy - best_party;
}

int avm_test_main(void)
{
    __avm_debug_break();

    uint16_t checksum = 0;
    for (uint8_t repeat = 0; repeat < 17; ++repeat) {
        for (uint8_t i = 0; i < sizeof(masks) / sizeof(masks[0]); ++i) {
            uint8_t enemies = masks[i].enemies;
            uint8_t party = masks[i].party;
            checksum = (uint16_t)(checksum * 31u + score_position(enemies, party));
        }
    }
    battle_masks_result = checksum;

    __avm_debug_break();
    return checksum == 0x30b4u ? 0 : 1;
}
