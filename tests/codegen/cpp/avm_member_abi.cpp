#include "../../support/cpp/avm_member_abi.h"

static int test_member_pointers() {
    Derived object;
    object.bias = 20;
    DerivedMember first = get_member(0);
    DerivedMember second = get_member(1);
    DerivedMember third = get_member(2);
    DerivedMember direct = get_member(3);
    DerivedMember null = get_member(4);

    if (!first || !second || !third || !direct || null || null != nullptr)
        return 1;
    if (second != get_adjusted_member() || first == second || second == third)
        return 2;
    if (invoke(object, first) != 21 || invoke(object, second) != 32 ||
        invoke(object, third) != 23 || invoke(object, direct) != 24)
        return 3;
    Member base_member = static_cast<Member>(direct);
    return (object.*base_member)() == 24 ? 0 : 4;
}

static int test_record_arguments() {
    SmallRecord small;
    small.padding[1] = 5;
    LargeRecord large;
    large.padding[2] = 7;
    bool small_ok = check_small(small);
    bool large_ok = check_large(large);
    return (small_ok ? 0 : 8) | (large_ok ? 0 : 16);
}

extern "C" int avm_test_main() {
    return test_record_arguments() | test_member_pointers();
}
