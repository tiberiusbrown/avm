#include "avm_member_abi.h"

int FirstBase::first_base() const { return 0; }
int MemberBase::first() const { return bias + 1; }
int MemberBase::second() const { return bias + 2; }
int MemberBase::third() const { return bias + 3; }
int MemberBase::direct() const { return bias + 4; }
int Derived::second() const { return bias + 12; }

Member get_member(unsigned index) {
    static const Member members[] = {
        &MemberBase::first, &MemberBase::second, &MemberBase::third,
        &MemberBase::direct, nullptr,
    };
    return members[index];
}

DerivedMember get_adjusted_member() { return &MemberBase::second; }

int invoke(const Derived &object, DerivedMember member) {
    return (object.*member)();
}

bool check_small(SmallRecord param) {
    return param.self == &param && param.padding[1] == 5;
}

bool check_large(LargeRecord param) {
    return param.self == &param && param.padding[2] == 7;
}
