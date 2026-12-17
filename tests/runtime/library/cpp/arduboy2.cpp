#include <Arduboy2.h>
#include <limits.h>
#include <string.h>

// This fixture exercises guest rendering as well as native drawing.
#pragma clang diagnostic ignored "-Wuser-defined-warnings"

namespace {
Arduboy2 arduboy;
const uint8_t PROGMEM bitmap[] = {0x05, 0x02};
const uint8_t PROGMEM xy_bitmap[] = {0x80, 0x40};
const uint8_t PROGMEM sprite[] = {2, 3, 0x00, 0x00, 0x01, 0x02};
const uint8_t PROGMEM plus_mask[] = {2, 3, 0x01, 0x07, 0x02, 0x07};
const uint8_t PROGMEM mask[] = {0x00, 0x00, 0x07, 0x07};
const uint8_t PROGMEM paged_sprite[] = {
    3, 19,
    0, 0, 0, 0, 0, 0, 0, 0, 0,
    0x01, 0x88, 0x54, 0x81, 0x02, 0x71, 0xff, 0xf8, 0xfd,
};
const uint8_t PROGMEM paged_mask[] = {
    0x18, 0xf0, 0x42, 0xa0, 0x08, 0xff, 0xf8, 0xfc, 0xfa,
};
}

#define CHECK(condition) do { if(!(condition)) return __LINE__; } while(0)

// Keep unrelated fixture calls in separate stack frames on AVM.
[[gnu::noinline]] static int check_graphics()
{
    static_assert(Arduboy2::width() == 128 && Arduboy2::height() == 64);
    static_assert(sizeof(Arduboy2::sBuffer) == 1024);
    static_assert(sizeof(const uint8_t PROGMEM *) == 3);
    static_assert(A_BUTTON == AVM_BUTTON_A && B_BUTTON == AVM_BUTTON_B);
    static_assert(UP_BUTTON == AVM_BUTTON_U && DOWN_BUTTON == AVM_BUTTON_D);
    static_assert(LEFT_BUTTON == AVM_BUTTON_L && RIGHT_BUTTON == AVM_BUTTON_R);
    arduboy.begin();
    CHECK(arduboy.getBuffer() == __avm_framebuffer);
    Arduboy2::sBuffer[128] = 2;
    CHECK(arduboy.getPixel(0, 9));
    arduboy.drawPixel(0, 9, INVERT);
    CHECK(arduboy.getBuffer()[128] == 0);
    arduboy.drawPixel(-1, 9);
    arduboy.drawPixel(0, 64);
    CHECK(!arduboy.getPixel(128, 0) && !arduboy.getPixel(0, 64));

    arduboy.fillRect(-2, 7, 4, 3);
    CHECK(arduboy.getPixel(0, 7) && arduboy.getPixel(1, 9));
    CHECK(!arduboy.getPixel(2, 7) && !arduboy.getPixel(0, 10));
    arduboy.fillRect(0, 8, 1, 2, INVERT);
    CHECK(!arduboy.getPixel(0, 8) && !arduboy.getPixel(0, 9));
    CHECK(arduboy.getPixel(0, 7) && arduboy.getPixel(1, 8));
    arduboy.drawRect(5, 5, 1, 3, INVERT);
    CHECK(arduboy.getPixel(5, 5) && arduboy.getPixel(5, 6) && arduboy.getPixel(5, 7));
    arduboy.drawRect(5, 5, 1, 3, BLACK);
    CHECK(!arduboy.getPixel(5, 5) && !arduboy.getPixel(5, 6) && !arduboy.getPixel(5, 7));
    arduboy.drawRect(-1, 12, 4, 1);
    arduboy.drawRect(4, 12, 0, 2);
    CHECK(arduboy.getPixel(0, 12) && arduboy.getPixel(2, 12) &&
          !arduboy.getPixel(3, 12) && !arduboy.getPixel(4, 12));
    arduboy.drawLine(-2, -2, 2, 2);
    CHECK(arduboy.getPixel(0, 0) && arduboy.getPixel(2, 2) && !arduboy.getPixel(1, 2));
    arduboy.drawCircle(16, 16, 3, INVERT);
    CHECK(arduboy.getPixel(16, 13) && arduboy.getPixel(19, 16) && !arduboy.getPixel(16, 16));
    arduboy.fillCircle(16, 16, 3);
    CHECK(arduboy.getPixel(16, 16) && !arduboy.getPixel(19, 19));
    CHECK(arduboy.collide(Point(6, 7), Rect(6, 6, 2, 2)));
    CHECK(!arduboy.collide(Rect(0, 0, 5, 5), Rect(5, 0, 4, 4)));

    arduboy.clear();
    arduboy.drawBitmap(-1, 6, bitmap, 2, 3);
    CHECK(arduboy.getPixel(0, 7) && !arduboy.getPixel(0, 6));
    arduboy.drawSlowXYBitmap(10, 10, xy_bitmap, 2, 2);
    CHECK(arduboy.getPixel(10, 10) && arduboy.getPixel(11, 11));
    CHECK(!arduboy.getPixel(11, 10));

    arduboy.fillRect(24, 7, 2, 4);
    Sprites::drawOverwrite(24, 7, sprite, 1);
    CHECK(arduboy.getPixel(24, 7) && !arduboy.getPixel(24, 8));
    CHECK(arduboy.getPixel(25, 8) && arduboy.getPixel(25, 10));
    SpritesB::drawErase(24, 7, sprite, 1);
    CHECK(!arduboy.getPixel(24, 7) && !arduboy.getPixel(25, 8));
    SpritesB::drawSelfMasked(24, 7, sprite, 1);
    CHECK(arduboy.getPixel(24, 7) && arduboy.getPixel(25, 8));
    arduboy.fillRect(24, 7, 2, 4);
    Sprites::drawPlusMask(24, 7, plus_mask, 0);
    CHECK(!arduboy.getPixel(25, 7) && arduboy.getPixel(25, 8));
    arduboy.fillRect(24, 7, 2, 4);
    Sprites::drawExternalMask(24, 7, sprite, mask, 1, 1);
    CHECK(arduboy.getPixel(24, 7) && !arduboy.getPixel(25, 7));
    CHECK(arduboy.getPixel(25, 8) && arduboy.getPixel(25, 10));

    return 0;
}

[[gnu::noinline]] static int check_shape_edges()
{
    CHECK(arduboy.collide(Point(INT16_MAX, INT16_MAX), Rect(INT16_MAX - 1, INT16_MAX, 2, 1)));
    CHECK(!arduboy.collide(Point(INT16_MAX, 0), Rect(INT16_MIN, 0, 255, 1)));
    CHECK(arduboy.collide(Rect(INT16_MAX, 0, 2, 1), Rect(INT16_MAX - 1, 0, 2, 1)));
    CHECK(!arduboy.collide(Rect(INT16_MAX, 0, 2, 1), Rect(INT16_MIN, 0, 255, 1)));
    CHECK(!arduboy.collide(Rect(5, 0, 0, 1), Rect(4, 0, 2, 1)));

    arduboy.fillScreen(WHITE);
    for(auto byte : Arduboy2::sBuffer)
        CHECK(byte == 0xff);
    arduboy.drawPixel(4, 4, BLACK);
    arduboy.fillScreen(INVERT);
    CHECK(Arduboy2::sBuffer[4] == 0x10);
    arduboy.fillScreen(BLACK);
    for(auto byte : Arduboy2::sBuffer)
        CHECK(byte == 0);
    arduboy.drawLine(10, 10, 12, 14);
    CHECK(arduboy.getPixel(11, 11) && arduboy.getPixel(11, 12) &&
          arduboy.getPixel(12, 13) && !arduboy.getPixel(10, 11));
    arduboy.drawLine(12, 14, 10, 10, INVERT);
    CHECK(arduboy.getPixel(11, 11) && arduboy.getPixel(10, 11) &&
          !arduboy.getPixel(11, 12) && !arduboy.getPixel(12, 14));
    arduboy.fillCircle(-253, 30, 255);
    CHECK(arduboy.getPixel(2, 30) && !arduboy.getPixel(2, 31) && arduboy.getPixel(1, 31));
    arduboy.drawTriangle(20, 10, 28, 10, 20, 18);
    CHECK(arduboy.getPixel(24, 10) && arduboy.getPixel(24, 14) && arduboy.getPixel(20, 14));
    CHECK(!arduboy.getPixel(22, 12));
    return 0;
}

[[gnu::noinline]] static int check_bitmap_pages()
{
    const uint8_t PROGMEM *image = paged_sprite + 11;
    static const Point origins[] = {{-1, -11}, {27, 7}, {33, 24}, {127, 59}};
    static const uint8_t colors[] = {BLACK, WHITE, INVERT};
    for(auto origin : origins) {
        for(uint8_t mode = 0; mode < 4; ++mode) {
            memset(arduboy.getBuffer(), 0x55, sizeof(Arduboy2::sBuffer));
            if(mode == 3)
                Sprites::drawExternalMask(origin.x, origin.y, paged_sprite, paged_mask, 1, 0);
            else
                arduboy.drawBitmap(origin.x, origin.y, image, 3, 19, colors[mode]);
            for(int16_t y = origin.y - 1; y <= origin.y + 19; ++y) {
                if(y < 0 || y >= HEIGHT)
                    continue;
                for(int16_t x = origin.x - 1; x <= origin.x + 3; ++x) {
                    if(x < 0 || x >= WIDTH)
                        continue;
                    const int16_t sx = x - origin.x, sy = y - origin.y;
                    bool expected = !(y & 1);
                    if(sx >= 0 && sx < 3 && sy >= 0 && sy < 19) {
                        const uint8_t index = 3 * (sy / 8) + sx;
                        const uint8_t bit = 1u << (sy & 7);
                        if(mode == 3 && (paged_mask[index] & bit))
                            expected = false;
                        if(image[index] & bit)
                            expected = mode == INVERT ? !expected : mode != BLACK;
                    }
                    CHECK(arduboy.getPixel(x, y) == expected);
                }
            }
        }
    }

    static const uint8_t PROGMEM wide[] = {
        1, 2, 4, 8, 16, 32, 64, 128, 128, 64, 32, 16, 8, 4, 2, 1, 0x81, 0xff,
    };
    arduboy.clear();
    arduboy.drawBitmap(7, 4, wide, sizeof(wide), 8);
    CHECK(arduboy.getBuffer()[23] == 0x10 && arduboy.getBuffer()[128 + 23] == 0x08);
    CHECK(arduboy.getBuffer()[24] == 0xf0 && arduboy.getBuffer()[128 + 24] == 0x0f);
    CHECK(!arduboy.getBuffer()[25] && !arduboy.getBuffer()[128 + 25]);
    return 0;
}

[[gnu::noinline]] static int check_filled_shapes()
{
    arduboy.clear();
    arduboy.drawRoundRect(10, 10, 10, 8, 2, INVERT);
    CHECK(arduboy.getPixel(11, 10) && arduboy.getPixel(10, 11));
    CHECK(arduboy.getPixel(18, 17) && arduboy.getPixel(19, 16));
    CHECK(!arduboy.getPixel(10, 10) && !arduboy.getPixel(11, 11));
    arduboy.clear();
    arduboy.fillRoundRect(10, 10, 10, 8, 2, INVERT);
    CHECK(arduboy.getPixel(11, 10) && arduboy.getPixel(10, 11) && arduboy.getPixel(11, 11));
    CHECK(arduboy.getPixel(14, 14) && !arduboy.getPixel(10, 10));
    arduboy.fillRoundRect(10, 10, 10, 8, 2, INVERT);
    CHECK(!arduboy.getPixel(11, 10) && !arduboy.getPixel(10, 11) && !arduboy.getPixel(14, 14));
    arduboy.fillRoundRect(-2, -2, 10, 8, 255);
    CHECK(arduboy.getPixel(3, 2) && !arduboy.getPixel(8, 2));
    arduboy.drawRoundRect(20, 20, 1, 1, 3, INVERT);
    CHECK(arduboy.getPixel(20, 20));
    arduboy.drawRoundRect(21, 20, 2, 2, 1, INVERT);
    CHECK(arduboy.getPixel(21, 20) && arduboy.getPixel(22, 21));
    arduboy.fillRoundRect(24, 20, 2, 2, 1, INVERT);
    CHECK(arduboy.getPixel(24, 20) && arduboy.getPixel(25, 21));

    arduboy.clear();
    arduboy.fillTriangle(15, 24, 21, 24, 18, 19, INVERT);
    CHECK(arduboy.getPixel(18, 19) && arduboy.getPixel(18, 22));
    CHECK(arduboy.getPixel(15, 24) && arduboy.getPixel(21, 24) && !arduboy.getPixel(14, 24));
    arduboy.fillTriangle(3, 28, 7, 28, 5, 30);
    CHECK(arduboy.getPixel(3, 28) && arduboy.getPixel(7, 28) && arduboy.getPixel(5, 30));
    arduboy.fillTriangle(INT16_MIN, 32, INT16_MAX, 32, 0, 32);
    CHECK(arduboy.getPixel(0, 32) && arduboy.getPixel(127, 32));

    arduboy.clear();
    arduboy.fillTriangle(INT16_MIN, INT16_MIN, INT16_MAX, INT16_MIN, INT16_MAX, INT16_MAX);
    CHECK(arduboy.getPixel(5, 5) && !arduboy.getPixel(4, 5) && arduboy.getPixel(127, 63));
    arduboy.clear();
    arduboy.fillTriangle(3, -5, 10, -2, 3, 8);
    CHECK(arduboy.getPixel(3, 0) && arduboy.getPixel(9, 0) && !arduboy.getPixel(10, 0));
    CHECK(arduboy.getPixel(8, 1) && !arduboy.getPixel(9, 1) && arduboy.getPixel(3, 8));
    return 0;
}

[[gnu::noinline]] static int check_clipped_lines()
{
    static const Point endpoints[][2] = {
        {{-9, -6}, {110, 47}}, {{110, 47}, {-9, -6}},
        {{30, 75}, {10, -10}}, {{10, -10}, {30, 75}},
        {{130, 1}, {-6, 60}}, {{-6, 60}, {130, 1}},
    };
    for(const auto &line : endpoints) {
        arduboy.clear();
        const Point a = line[0], b = line[1];
        arduboy.drawLine(a.x, a.y, b.x, b.y);
        const int16_t dx = a.x < b.x ? b.x - a.x : a.x - b.x;
        const int16_t dy = a.y < b.y ? b.y - a.y : a.y - b.y;
        const bool steep = dy > dx;
        const int16_t major = steep ? dy : dx, minor = steep ? dx : dy;
        for(int16_t i = 0; i <= major; ++i) {
            const int16_t offset = (int32_t(i) * minor + major / 2) / major;
            const int16_t x = a.x + (a.x > b.x ? -1 : 1) * (steep ? offset : i);
            const int16_t y = a.y + (a.y > b.y ? -1 : 1) * (steep ? i : offset);
            arduboy.drawPixel(x, y, INVERT);
        }
        for(uint8_t byte : Arduboy2::sBuffer)
            CHECK(byte == 0);
    }
    arduboy.drawLine(INT16_MIN, INT16_MIN, INT16_MAX, INT16_MAX);
    CHECK(arduboy.getPixel(0, 0) && arduboy.getPixel(63, 63) && !arduboy.getPixel(64, 63));
    return 0;
}

[[gnu::noinline]] static int check_shape_sprites()
{
    static const uint8_t radii[] = {1, 3, 4, 5, 8, 12, 16, 17};
    static const uint8_t colors[] = {WHITE, INVERT, INVERT, BLACK};
    for(uint8_t radius : radii) {
        arduboy.clear();
        const uint8_t size = 2 * radius + 8;
        // The XOR paths rasterize the same shape in guest code. Compare entire
        // framebuffers with the native sprite paths, including clipped edges.
        for(uint8_t i = 0; i < sizeof(colors); ++i) {
            const uint8_t color = colors[i];
            arduboy.drawCircle(-1, 2, radius, color);
            arduboy.fillCircle(60, 20, radius, color);
            arduboy.drawRoundRect(110, -3, size, size, radius, color);
            arduboy.fillRoundRect(96, 40, size, size, radius, color);
            if(!(i & 1u))
                continue;
            for(uint8_t byte : Arduboy2::sBuffer)
                CHECK(byte == 0);
        }
    }
    return 0;
}

[[gnu::noinline]] static int check_raw_text()
{
    arduboy.clear();
    arduboy.setTextSize(1);
    arduboy.setTextWrap(false);
    CHECK(!arduboy.getTextRawMode());
    arduboy.setTextRawMode(true);
    CHECK(arduboy.getTextRawMode());
    const auto *buffer = arduboy.getBuffer();
    CHECK(arduboy.write('\n') == 1 && arduboy.write('\r') == 1);
    CHECK(arduboy.write(uint8_t(0xdb)) == 1 && arduboy.getCursorX() == 18 && arduboy.getCursorY() == 0);
    CHECK(buffer[0] == 0xff && buffer[1] == 0xe7 && buffer[2] == 0xdb && buffer[5] == 0);
    CHECK(buffer[6] == 0x40 && buffer[7] == 0x7f && buffer[8] == 0x05 && buffer[11] == 0);
    CHECK(buffer[12] == 0xff && buffer[16] == 0xff && buffer[17] == 0);
    arduboy.drawChar(24, 0, 0xdb, WHITE, BLACK, 2);
    CHECK(arduboy.getPixel(33, 15) && !arduboy.getPixel(34, 15));
    arduboy.setTextRawMode(false);
    CHECK(arduboy.write('\r') == 1 && arduboy.getCursorX() == 18);
    CHECK(arduboy.write('\n') == 1 && arduboy.getCursorX() == 0 && arduboy.getCursorY() == 8);
    return 0;
}

[[gnu::noinline]] static int check_double_size_text()
{
    for(uint8_t raw = 0; raw < 2; ++raw) {
        arduboy.setTextRawMode(raw);
        const uint8_t glyph = raw ? '\n' : 'A';
        // Compare the native sprites to the guest inversion path with
        // unaligned glyphs clipped at opposite corners of the screen.
        arduboy.clear();
        arduboy.drawChar(-3, -5, glyph, WHITE, WHITE, 2);
        arduboy.drawChar(121, 55, glyph, WHITE, WHITE, 2);
        arduboy.drawChar(-3, -5, glyph, INVERT, INVERT, 2);
        arduboy.drawChar(121, 55, glyph, INVERT, INVERT, 2);
        for(uint8_t byte : Arduboy2::sBuffer)
            CHECK(byte == 0);

        arduboy.fillScreen(WHITE);
        arduboy.drawChar(8, 7, glyph, BLACK, BLACK, 2);
        arduboy.drawChar(8, 7, glyph, INVERT, INVERT, 2);
        for(uint8_t byte : Arduboy2::sBuffer)
            CHECK(byte == 0xff);
    }
    arduboy.setTextRawMode(false);
    return 0;
}

[[gnu::noinline]] static int check_flash_print()
{
    arduboy.clear();
    arduboy.setTextSize(1);
    arduboy.setTextWrap(false);
    CHECK(arduboy.print(F("")) == 0 && arduboy.getCursorX() == 0);
    CHECK(arduboy.print(F("1234567890123456")) == 16 && arduboy.getCursorX() == 96);

    arduboy.clear();
    CHECK(arduboy.print(F("123456789012345\r\nL")) == 18);
    CHECK(arduboy.getCursorX() == 6 && arduboy.getCursorY() == 8);
    CHECK(arduboy.getPixel(0, 8) && !arduboy.getPixel(5, 15));

    arduboy.clear();
    arduboy.setTextRawMode(true);
    CHECK(arduboy.print(F("                \xdb")) == 17);
    CHECK(arduboy.getCursorX() == 102 && arduboy.getCursorY() == 0);
    CHECK(arduboy.getBuffer()[96] == 0xff && arduboy.getBuffer()[101] == 0);
    arduboy.setTextRawMode(false);
    return 0;
}

[[gnu::noinline]] static int check_text_and_display()
{
    arduboy.clear();
    arduboy.fillRect(0, 0, 6, 8);
    CHECK(arduboy.print(F("L")) == 1 && arduboy.getCursorX() == 6);
    CHECK(arduboy.getPixel(0, 0) && !arduboy.getPixel(5, 7));
    arduboy.drawChar(8, 1, 'L', WHITE, BLACK, 2);
    CHECK(arduboy.getPixel(9, 1) && arduboy.getPixel(8, 14));
    CHECK(!arduboy.getPixel(10, 1) && !arduboy.getPixel(8, 15));
    arduboy.drawChar(8, 1, 'L', INVERT, INVERT, 2);
    CHECK(!arduboy.getPixel(9, 1) && !arduboy.getPixel(8, 14));
    CHECK(!arduboy.getPixel(10, 1));
    arduboy.drawChar(-254, -254, 'L', WHITE, BLACK, 255);
    CHECK(arduboy.getPixel(0, 0) && arduboy.getPixel(0, 63) && !arduboy.getPixel(1, 0));
    arduboy.fillScreen(WHITE);
    arduboy.drawChar(8, 1, 'L', WHITE, INVERT, 2);
    CHECK(arduboy.getPixel(7, 1) && arduboy.getPixel(8, 1) && !arduboy.getPixel(10, 1));
    arduboy.clear();
    arduboy.drawPixel(0, 0);
    arduboy.setCursor(123, 16);
    arduboy.setTextWrap(true);
    CHECK(arduboy.print('L') == 1 && arduboy.getCursorX() == 129);
    CHECK(arduboy.print('L') == 1 && arduboy.getCursorX() == 6 && arduboy.getCursorY() == 24);
    CHECK(arduboy.println(255, HEX) == 4 && arduboy.getCursorX() == 0);
    CHECK(arduboy.print(ULONG_MAX, BIN) == 32);
    CHECK(arduboy.print(LONG_MIN) == 11);
    CHECK(arduboy.print(8, OCT) == 2 && arduboy.print(8, 3) == 2);
    CHECK(arduboy.print(1.25, 2) == 4);
    arduboy.setTextWrap(false);
    arduboy.setCursor(0, 40);
    arduboy.print(-27);
    arduboy.print(' ');
    arduboy.print(0xaf, HEX);
    arduboy.print(' ');
    arduboy.print(1.25, 2);
    arduboy.setCursor(0, 48);
    arduboy.print(F("-27 AF 1.25"));
    const auto *buffer = arduboy.getBuffer();
    for(uint8_t x = 0; x < 66; ++x)
        CHECK(buffer[5 * WIDTH + x] == buffer[6 * WIDTH + x]);

    CHECK(!arduboy.getTextRawMode());
    arduboy.setCursor(0, 32);
    CHECK(arduboy.print(1.25L, 2) == 4);
    for(uint8_t x = 42; x < 66; ++x)
        CHECK(buffer[4 * WIDTH + x - 42] == buffer[6 * WIDTH + x]);

    arduboy.displayOff();
    arduboy.sendLCDCommand(0xe3);
    arduboy.flipVertical(true);
    arduboy.flipHorizontal(true);
    arduboy.invert(true);
    arduboy.allPixelsOn(true);
    arduboy.displayOn();
    CHECK(arduboy.getPixel(0, 0));
    arduboy.flipVertical(false);
    arduboy.flipHorizontal(false);
    arduboy.invert(false);
    arduboy.allPixelsOn(false);
    arduboy.display(CLEAR_BUFFER);
    CHECK(!arduboy.getPixel(0, 0));

    return 0;
}

extern "C" int avm_test_main()
{
    if(check_graphics() || check_shape_edges() || check_bitmap_pages() ||
       check_filled_shapes() || check_clipped_lines() || check_shape_sprites() ||
       check_text_and_display() || check_raw_text() || check_double_size_text() ||
       check_flash_print())
        return 1;

    arduboy.setFrameRate(100);
    const uint16_t start = avm_millis();
    while(!arduboy.nextFrameDEV()) {}
    CHECK((uint16_t)(avm_millis() - start) >= 9);
    CHECK(arduboy.frameCount == 1 && !arduboy.everyXFrames(2));
    while(!arduboy.nextFrame()) {}
    CHECK(arduboy.frameCount == 2 && arduboy.everyXFrames(2));

    avm_audio_volume(80);
    arduboy.audio.off();
    CHECK(!arduboy.audio.enabled());
    arduboy.audio.toggle();
    CHECK(arduboy.audio.enabled() && avm_audio_get_volume() == 80);
    return 0;
}
