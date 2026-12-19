#include <stddef.h>
#include <stdint.h>

enum { TABLE_COUNT = 4, RECORD_CAPACITY = 8, CELL_MASK = 31 };

struct record {
    uint8_t cell_flags;
    uint8_t health;
    uint8_t id;
    uint8_t energy;
};

struct record_table {
    uint8_t field;
    struct record records[RECORD_CAPACITY];
    uint8_t count;
};

_Static_assert(sizeof(struct record) == 4, "record stride");
_Static_assert(offsetof(struct record_table, count) == 33, "record count offset");

// The cell match short-circuits the health load, giving two blocks that
// access adjacent fields through the same loop induction pointer.
static __attribute__((noinline)) uint8_t record_at(const struct record_table *table,
                                                   uint8_t cell)
{
    for (uint8_t i = 0; i < table->count; ++i) {
        if ((table->records[i].cell_flags & CELL_MASK) == cell &&
            table->records[i].health)
            return i;
    }
    return RECORD_CAPACITY;
}

static struct record_table tables[TABLE_COUNT];
static volatile uint16_t record_field_lookup_result;

int avm_test_main(void)
{
    for (uint8_t table = 0; table < TABLE_COUNT; ++table) {
        tables[table].count = table * 2u + 2u;
        for (uint8_t i = 0; i < RECORD_CAPACITY; ++i) {
            tables[table].records[i].cell_flags = (i * 3u + table) | ((i & 1u) << 5);
            tables[table].records[i].health = i % 3u ? i + 5u : 0;
        }
    }

    __avm_debug_break();

    uint16_t checksum = 0;
    for (uint8_t repeat = 0; repeat < TABLE_COUNT; ++repeat) {
        for (uint8_t cell = 0; cell <= CELL_MASK; ++cell) {
            const struct record_table *table = &tables[(cell + repeat) % TABLE_COUNT];
            checksum += record_at(table, cell);
        }
    }
    record_field_lookup_result = checksum;

    __avm_debug_break();
    return 0;
}
