#include <stdint.h>

enum { RECORD_COUNT = 16, RECORD_MISSING = 255 };

struct record {
    uint16_t coordinate;
    uint8_t active;
    uint8_t state[5];
};

static struct record records[RECORD_COUNT];
static volatile uint16_t conditional_record_scan_result;

static __attribute__((noinline)) uint8_t record_at(uint16_t coordinate)
{
    for (uint8_t i = 0; i < RECORD_COUNT; ++i) {
        if (records[i].coordinate == coordinate && records[i].active)
            return i;
    }
    return RECORD_MISSING;
}

int avm_test_main(void)
{
    for (uint8_t i = 0; i < RECORD_COUNT; ++i) {
        records[i].coordinate = 0x1210u + i * 0x0101u;
        records[i].active = i != 1 && i != 7 && i != 11 ? i + 1u : 0;
    }
    records[8].coordinate = records[1].coordinate;
    records[13].coordinate = records[3].coordinate;

    // Each repetition must perform the lookups, even when the record table
    // is unchanged throughout the measured interval.
    static volatile uint16_t queries[] = {
        0x1210, 0x1311, 0x1211, 0x1513, 0x1917, 0x211f,
        0x1412, 0x1d1b, 0x201e, 0x1a18, 0x221f, 0xffff,
    };

    __avm_debug_break();

    uint16_t checksum = 0;
    for (uint8_t repeat = 0; repeat < 16; ++repeat) {
        for (uint8_t i = 0; i < sizeof queries / sizeof queries[0]; ++i)
            checksum += record_at(queries[i]);
    }
    conditional_record_scan_result = checksum;

    __avm_debug_break();
    return 0;
}
