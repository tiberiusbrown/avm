#include <stddef.h>
#include <stdatomic.h>

#include <avm/pgmspace.h>

typedef int (*callback)(void);
typedef const int AVM_PROGMEM *program_pointer;

static_assert(alignof(_Atomic(int)) == 1);
static_assert(alignof(_Atomic(long)) == 1);
static_assert(sizeof(_Atomic(callback)) == 3);
static_assert(alignof(_Atomic(callback)) == 1);
static_assert(sizeof(_Atomic(program_pointer)) == 3);
static_assert(alignof(_Atomic(program_pointer)) == 1);

static struct atomic_fields {
    volatile unsigned char before;
    _Atomic(int) half;
    _Atomic(long) word;
    _Atomic(callback) code;
    _Atomic(program_pointer) program;
    volatile unsigned char after;
} fields;

static_assert(offsetof(struct atomic_fields, half) == 1);
static_assert(offsetof(struct atomic_fields, word) == 3);
static_assert(offsetof(struct atomic_fields, code) == 7);
static_assert(offsetof(struct atomic_fields, program) == 10);
static_assert(offsetof(struct atomic_fields, after) == 13);
static_assert(sizeof(fields) == 14);

#define CHECK(expression) do { if (!(expression)) return __LINE__; } while (0)

static int code_first(void) { return 7; }
static int code_second(void) { return 13; }
static const int AVM_PROGMEM program_values[] = {31, 37, 41};
static program_pointer byte_addressed_pointer;

static __attribute__((noinline)) int check_code(void)
{
    fields.code = code_first;
    callback expected = code_second;
    CHECK(!atomic_compare_exchange_strong(&fields.code, &expected, code_second));
    CHECK(expected == code_first);
    CHECK(atomic_compare_exchange_strong(&fields.code, &expected, code_second));
    CHECK(fields.code() == 13);
    CHECK(atomic_exchange(&fields.code, code_first) == code_second);
    CHECK(atomic_load(&fields.code) == code_first);
    return 0;
}

static __attribute__((noinline)) int check_program(void)
{
    atomic_store(&fields.program, program_values);
    CHECK(*atomic_load(&fields.program) == 31);
    CHECK(atomic_exchange(&fields.program, program_values + 1) == program_values);
    program_pointer expected = program_values;
    CHECK(!atomic_compare_exchange_strong(&fields.program, &expected,
                                          program_values + 2));
    CHECK(expected == program_values + 1);
    CHECK(atomic_compare_exchange_strong(&fields.program, &expected,
                                         program_values + 2));
    CHECK(atomic_fetch_add(&fields.program, -1) == program_values + 2);
    CHECK(*atomic_load(&fields.program) == 37);
    CHECK(atomic_fetch_sub(&fields.program, 1) == program_values + 1);
    CHECK(*atomic_load(&fields.program) == 31);

    byte_addressed_pointer = program_values + 2;
    CHECK(__atomic_sub_fetch(&byte_addressed_pointer, sizeof(int),
                             __ATOMIC_ACQ_REL) == program_values + 1);
    CHECK(__atomic_load_n(&byte_addressed_pointer, __ATOMIC_RELAXED) ==
           program_values + 1);
    return 0;
}

int avm_test_main(void)
{
    fields.before = 0x5a;
    fields.after = 0xa5;
    atomic_store(&fields.half, 0x1234);
    atomic_store(&fields.word, 0x56789abcL);

    int status = check_code();
    if (status)
        return status;
    status = check_program();
    if (status)
        return status;

    CHECK(atomic_load(&fields.half) == 0x1234);
    CHECK(atomic_load(&fields.word) == 0x56789abcL);
    CHECK(fields.before == 0x5a && fields.after == 0xa5);
    return 0;
}
