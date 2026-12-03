__attribute__((noinline))
unsigned char crt_lto_read_frame(const unsigned char *frame, unsigned size) {
    const volatile unsigned char *bytes = frame;
    return bytes[0] + bytes[size - 1];
}

static int (*volatile escaped_entry)(void);

void crt_lto_escape(int (*entry)(void)) {
    escaped_entry = entry;
}
