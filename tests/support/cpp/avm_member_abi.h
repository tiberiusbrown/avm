struct FirstBase {
    virtual int first_base() const;
};

struct MemberBase {
    int bias;

    virtual int first() const;
    virtual int second() const;
    virtual int third() const;
    int direct() const;
};

struct Derived : FirstBase, MemberBase {
    int second() const override;
};

using Member = int (MemberBase::*)() const;
using DerivedMember = int (Derived::*)() const;
static_assert(sizeof(Member) == 5 && alignof(Member) == 1);

Member get_member(unsigned index);
DerivedMember get_adjusted_member();
int invoke(const Derived &object, DerivedMember member);

template<unsigned Padding> struct Record {
    Record() : self(this), padding{} {}
    Record(const Record &other) : self(this) {
        for (unsigned i = 0; i < Padding; ++i)
            padding[i] = other.padding[i];
    }
    ~Record() {}

    const Record *self;
    char padding[Padding];
};

using SmallRecord = Record<2>;
using LargeRecord = Record<3>;
static_assert(sizeof(SmallRecord) == 4 && sizeof(LargeRecord) == 5);

bool check_small(SmallRecord param);
bool check_large(LargeRecord param);
