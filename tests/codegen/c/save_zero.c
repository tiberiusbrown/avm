#include <avm.h>
#include <stdbool.h>
#include <stdint.h>

#include "test_hex_output.h"

#if defined(__clang__) || defined(__GNUC__)
#define NOINLINE __attribute__((noinline))
#else
#define NOINLINE
#endif

static uint16_t ordinary_data = 0x1357;

static NOINLINE void call_save(void)
{
    avm_save(&ordinary_data, 0);
}

static NOINLINE bool call_load(void)
{
    return avm_load(&ordinary_data, 0);
}

static NOINLINE bool call_save_exists(void)
{
    return avm_save_exists(0);
}

int avm_test_main(void)
{
    ordinary_data = 0x2468;
    const bool exists_before = call_save_exists();
    const bool load_before = call_load();

    call_save();
    call_save();

    avm_save((const void *)(uintptr_t)0x00ff, 2);
    avm_save(&ordinary_data, UINT16_MAX);
    const bool exists_after = call_save_exists() || avm_save_exists(2) ||
        avm_save_exists(UINT16_MAX);
    const bool load_after = call_load();
    const bool data_unchanged = ordinary_data == 0x2468;

    test_line16("E0", exists_before);
    test_line16("L0", load_before);
    test_line16("E1", exists_after);
    test_line16("L1", load_after);
    test_line16("D0", data_unchanged);

    return exists_before || load_before || exists_after || load_after ||
           !data_unchanged;
}
