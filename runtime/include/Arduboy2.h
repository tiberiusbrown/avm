#ifndef AVM_ARDUBOY2_H
#define AVM_ARDUBOY2_H

#include <EEPROM.h>
#include <Sprites.h>
#include <SpritesB.h>
#include <avm.h>

#define WIDTH 128
#define HEIGHT 64

#define BLACK 0
#define WHITE 1
#define INVERT 2
#define CLEAR_BUFFER true

#define ARDUBOY_UNIT_NAME_LEN 6
#define ARDUBOY_UNIT_NAME_BUFFER_SIZE (ARDUBOY_UNIT_NAME_LEN + 1)
#define EEPROM_STORAGE_SPACE_START 16

#define UP_BUTTON (1u << 7)
#define RIGHT_BUTTON (1u << 6)
#define LEFT_BUTTON (1u << 5)
#define DOWN_BUTTON (1u << 4)
#define A_BUTTON (1u << 3)
#define B_BUTTON (1u << 2)

#define BIN 2
#define OCT 8
#define DEC 10
#define HEX 16

#define AVM_ARDUBOY2_UNAVAILABLE(message) __attribute__((unavailable(message)))
#define AVM_ARDUBOY2_WARNING(condition, message) \
    __attribute__((diagnose_if(condition, message, "warning")))

namespace arduboy2_shapes {
inline constexpr uint8_t sprite_radius_limit = 16;
inline constexpr uint8_t filled_corner_sprite_min = 3;

constexpr uint8_t corner_radius(uint8_t w, uint8_t h, uint8_t radius)
{
    const uint8_t limit = (w < h ? w : h) / 2;
    return radius < limit ? radius : limit;
}

constexpr bool filled_corner_uses_sprite(uint8_t radius)
{
    return radius >= filled_corner_sprite_min && radius <= sprite_radius_limit;
}
}

class String;
class Printable;
class __FlashStringHelper;

struct Point {
    int16_t x, y;

    Point() = default;
    constexpr Point(int16_t x, int16_t y) : x(x), y(y) {}
};

struct Rect {
    int16_t x, y;
    uint8_t width, height;

    Rect() = default;
    constexpr Rect(int16_t x, int16_t y, uint8_t width, uint8_t height)
        : x(x), y(y), width(width), height(height) {}
};

class Arduboy2Audio {
public:
    static bool enabled() { return avm_audio_get_volume() != 0; }
    static void on();
    static void off();
    static void toggle() { enabled() ? off() : on(); }

    static void begin()
        AVM_ARDUBOY2_WARNING(true, "audio.begin applies the saved mute setting to the AVM mixer");
    static void saveOnOff()
        AVM_ARDUBOY2_WARNING(true, "audio.saveOnOff stores the mute setting. Call audio.begin to restore it");
};

class Arduboy2Core {
public:
    static constexpr uint8_t width() { return WIDTH; }
    static constexpr uint8_t height() { return HEIGHT; }

    static void boot() { avm_set_frame_duration(16); }
    static void idle() { avm_idle(); }
    static uint8_t buttonsState() { return avm_buttons(); }
    static unsigned long generateRandomSeed() { return avm_generate_random_seed(); }
    static void sendLCDCommand(uint8_t command) { avm_send_display_command(&command, 1); }
    static void invert(bool inverse) { sendLCDCommand(inverse ? 0xa7 : 0xa6); }
    static void allPixelsOn(bool on) { sendLCDCommand(on ? 0xa5 : 0xa4); }
    // All supported OLEDs boot with segment remap and reversed COM scan.
    static void flipHorizontal(bool flipped) { sendLCDCommand(flipped ? 0xa0 : 0xa1); }
    static void flipVertical(bool flipped) { sendLCDCommand(flipped ? 0xc0 : 0xc8); }
    static void displayOff() { sendLCDCommand(0xae); }
    static void displayOn() { sendLCDCommand(0xaf); }
    static void delayShort(uint16_t ms);

    AVM_ARDUBOY2_UNAVAILABLE("AVM manages the display bus; use sendLCDCommand")
    static void LCDDataMode();
    AVM_ARDUBOY2_UNAVAILABLE("AVM manages the display bus; use sendLCDCommand")
    static void LCDCommandMode();
    AVM_ARDUBOY2_UNAVAILABLE("AVM guests have no direct SPI access")
    static void SPItransfer(uint8_t data);
    AVM_ARDUBOY2_UNAVAILABLE("AVM guests have no direct SPI access")
    static uint8_t SPItransferAndRead(uint8_t data);
    AVM_ARDUBOY2_UNAVAILABLE("AVM presents the shared framebuffer; use drawBitmap and display")
    static void paint8Pixels(uint8_t pixels);
    AVM_ARDUBOY2_UNAVAILABLE("AVM cannot paint the display independently of the framebuffer")
    static void paintScreen(const uint8_t PROGMEM *image);
    AVM_ARDUBOY2_UNAVAILABLE("AVM cannot paint the display independently of the framebuffer")
    static void paintScreen(uint8_t *image, bool clear = false);
    AVM_ARDUBOY2_UNAVAILABLE("AVM cannot blank the display independently of the framebuffer")
    static void blank();

    AVM_ARDUBOY2_UNAVAILABLE("AVM guests have no RGB LED control")
    static void setRGBled(uint8_t red, uint8_t green, uint8_t blue);
    AVM_ARDUBOY2_UNAVAILABLE("AVM guests have no RGB LED control")
    static void setRGBled(uint8_t color, uint8_t value);
    AVM_ARDUBOY2_UNAVAILABLE("AVM guests have no RGB LED control")
    static void freeRGBled();
    AVM_ARDUBOY2_UNAVAILABLE("AVM guests have no RGB LED control")
    static void digitalWriteRGB(uint8_t red, uint8_t green, uint8_t blue);
    AVM_ARDUBOY2_UNAVAILABLE("AVM guests have no RGB LED control")
    static void digitalWriteRGB(uint8_t color, uint8_t value);
    AVM_ARDUBOY2_UNAVAILABLE("AVM guests have no bootloader control")
    static void safeMode();
    AVM_ARDUBOY2_UNAVAILABLE("AVM guests have no bootloader control")
    static void exitToBootloader();
};

class Arduboy2Base : public Arduboy2Core {
public:
    static constexpr auto &sBuffer = __avm_framebuffer;
    static uint16_t frameCount;
    static Arduboy2Audio audio;

    static void begin();
    static void setFrameRate(uint8_t rate) { avm_set_frame_rate(rate); }
    static void setFrameDuration(uint8_t duration) { avm_set_frame_duration(duration); }
    static bool nextFrame();
    static bool everyXFrames(uint8_t frames) { return frames && frameCount % frames == 0; }

    static bool pressed(uint8_t buttons) { return avm_pressed(buttons); }
    static bool anyPressed(uint8_t buttons) { return avm_any_pressed(buttons); }
    static bool notPressed(uint8_t buttons) { return avm_not_pressed(buttons); }
    static void pollButtons() { avm_poll_buttons(); }
    static bool justPressed(uint8_t button) { return avm_just_pressed(button); }
    static bool justReleased(uint8_t button) { return avm_just_released(button); }
    static void waitNoButtons();
    static void initRandomSeed() { avm_init_random_seed(); }

    static uint8_t *getBuffer() { return __avm_framebuffer; }
    static void display() { avm_display(false); }
    static void display(bool clear) { avm_display(clear); }
    static void clear();
    static void fillScreen(uint8_t color = WHITE)
        AVM_ARDUBOY2_WARNING(color > WHITE, "fillScreen with inversion renders in AVM guest code");
    static void drawPixel(int16_t x, int16_t y, uint8_t color = WHITE)
        AVM_ARDUBOY2_WARNING(true,
            "drawPixel renders in AVM guest code. Use native sprite or rectangle drawing for groups of pixels");
    static uint8_t getPixel(uint8_t x, uint8_t y)
        AVM_ARDUBOY2_WARNING(true,
            "getPixel reads the framebuffer in AVM guest code. Use getBuffer for bulk reads");
    static void drawFastHLine(int16_t x, int16_t y, uint8_t w, uint8_t color = WHITE)
        AVM_ARDUBOY2_WARNING(color > WHITE, "drawFastHLine with inversion renders in AVM guest code")
    {
        fillRect(x, y, w, 1, color);
    }
    static void drawFastVLine(int16_t x, int16_t y, uint8_t h, uint8_t color = WHITE)
        AVM_ARDUBOY2_WARNING(color > WHITE, "drawFastVLine with inversion renders in AVM guest code")
    {
        fillRect(x, y, 1, h, color);
    }
    static void drawLine(int16_t x0, int16_t y0, int16_t x1, int16_t y1,
                         uint8_t color = WHITE)
        AVM_ARDUBOY2_WARNING(color == INVERT || (x0 != x1 && y0 != y1),
            "drawLine computes visible spans in AVM guest code");
    static void drawRect(int16_t x, int16_t y, uint8_t w, uint8_t h,
                         uint8_t color = WHITE)
        AVM_ARDUBOY2_WARNING(color > WHITE, "drawRect with inversion renders in AVM guest code");
    static void fillRect(int16_t x, int16_t y, uint8_t w, uint8_t h,
                         uint8_t color = WHITE)
        AVM_ARDUBOY2_WARNING(color > WHITE, "fillRect with inversion renders in AVM guest code");
    static void drawCircle(int16_t x, int16_t y, uint8_t r, uint8_t color = WHITE)
        AVM_ARDUBOY2_WARNING(color > WHITE || r > arduboy2_shapes::sprite_radius_limit,
            "drawCircle renders in AVM guest code with these arguments");
    static void fillCircle(int16_t x, int16_t y, uint8_t r, uint8_t color = WHITE)
        AVM_ARDUBOY2_WARNING(color > WHITE || r > arduboy2_shapes::sprite_radius_limit,
            "fillCircle renders in AVM guest code with these arguments");
    static void drawBitmap(int16_t x, int16_t y, const uint8_t PROGMEM *bitmap,
                           uint8_t w, uint8_t h, uint8_t color = WHITE)
        AVM_ARDUBOY2_WARNING(true,
            "drawBitmap renders in AVM guest code; add a sprite header and use Sprites::drawSelfMasked or Sprites::drawErase for frequent draws");
    static void drawSlowXYBitmap(int16_t x, int16_t y, const uint8_t PROGMEM *bitmap,
                                 uint8_t w, uint8_t h, uint8_t color = WHITE)
        AVM_ARDUBOY2_WARNING(true,
            "drawSlowXYBitmap renders in AVM guest code; convert the asset to page-major Sprites format for frequent draws");

    static bool collide(Point point, Rect rect);
    static bool collide(Rect a, Rect b);

    static void beginDoFirst()
        AVM_ARDUBOY2_WARNING(true,
            "beginDoFirst uses AVM startup and skips native startup button actions");
    AVM_ARDUBOY2_UNAVAILABLE("AVM has no Arduboy boot sequence")
    static void flashlight();
    AVM_ARDUBOY2_UNAVAILABLE("AVM has no system button actions")
    static void systemButtons();
    static void bootLogo()
        AVM_ARDUBOY2_WARNING(true, "bootLogo animates without LED effects on AVM");
    AVM_ARDUBOY2_UNAVAILABLE("AVM does not decode the compressed Arduboy logo. Use bootLogo")
    static void bootLogoCompressed();
    static void bootLogoSpritesSelfMasked()
        AVM_ARDUBOY2_WARNING(true, "bootLogoSpritesSelfMasked animates without LED effects on AVM");
    static void bootLogoSpritesOverwrite()
        AVM_ARDUBOY2_WARNING(true, "bootLogoSpritesOverwrite animates without LED effects on AVM");
    static void bootLogoSpritesBSelfMasked()
        AVM_ARDUBOY2_WARNING(true, "bootLogoSpritesBSelfMasked animates without LED effects on AVM");
    static void bootLogoSpritesBOverwrite()
        AVM_ARDUBOY2_WARNING(true, "bootLogoSpritesBOverwrite animates without LED effects on AVM");
    static bool bootLogoShell(void (&drawLogo)(int16_t))
        AVM_ARDUBOY2_WARNING(true, "bootLogoShell animates the supplied logo without LED effects");
    static const uint8_t PROGMEM arduboy_logo[176];
    AVM_ARDUBOY2_UNAVAILABLE("AVM supplies the uncompressed Arduboy bitmap and sprite")
    static const uint8_t PROGMEM arduboy_logo_compressed[];
    static const uint8_t PROGMEM arduboy_logo_sprite[178];

    static bool nextFrameDEV()
        AVM_ARDUBOY2_WARNING(true, "nextFrameDEV uses nextFrame without the frame overrun LED")
    {
        return nextFrame();
    }
    AVM_ARDUBOY2_UNAVAILABLE("AVM frame pacing does not measure cpuLoad")
    static int cpuLoad();
    AVM_ARDUBOY2_UNAVAILABLE("use buttonsState or the polled justPressed and justReleased APIs")
    static uint8_t currentButtonState;
    AVM_ARDUBOY2_UNAVAILABLE("use the polled justPressed and justReleased APIs")
    static uint8_t previousButtonState;

    AVM_ARDUBOY2_UNAVAILABLE("AVM does not decode Arduboy compressed bitmaps; convert the asset to drawBitmap or Sprites format")
    static void drawCompressed(int16_t x, int16_t y, const uint8_t PROGMEM *bitmap,
                               uint8_t color = WHITE);
    static void drawRoundRect(int16_t x, int16_t y, uint8_t w, uint8_t h, uint8_t r,
                              uint8_t color = WHITE)
        AVM_ARDUBOY2_WARNING(color > WHITE ||
            arduboy2_shapes::corner_radius(w, h, r) > arduboy2_shapes::sprite_radius_limit,
            "drawRoundRect rasterizes its corners in AVM guest code with these arguments");
    static void fillRoundRect(int16_t x, int16_t y, uint8_t w, uint8_t h, uint8_t r,
                              uint8_t color = WHITE)
        AVM_ARDUBOY2_WARNING(color > WHITE || (arduboy2_shapes::corner_radius(w, h, r) &&
            !arduboy2_shapes::filled_corner_uses_sprite(arduboy2_shapes::corner_radius(w, h, r))),
            "fillRoundRect rasterizes its corners in AVM guest code with these arguments");
    static void drawTriangle(int16_t x0, int16_t y0, int16_t x1, int16_t y1,
                             int16_t x2, int16_t y2, uint8_t color = WHITE)
        AVM_ARDUBOY2_WARNING(true, "drawTriangle renders with drawLine in AVM guest code");
    static void fillTriangle(int16_t x0, int16_t y0, int16_t x1, int16_t y1,
                             int16_t x2, int16_t y2, uint8_t color = WHITE)
        AVM_ARDUBOY2_WARNING(true, "fillTriangle computes its scanlines in AVM guest code");

    static uint16_t readUnitID();
    static void writeUnitID(uint16_t id);
    static uint8_t readUnitName(char *name);
    static void writeUnitName(const char *name);
    static bool readShowBootLogoFlag();
    static void writeShowBootLogoFlag(bool value);
    static bool readShowUnitNameFlag();
    static void writeShowUnitNameFlag(bool value);
    static bool readShowBootLogoLEDsFlag();
    static void writeShowBootLogoLEDsFlag(bool value);

protected:
    static void drawLogoBitmap(int16_t y);
    static void drawLogoSpritesSelfMasked(int16_t y);
    static void drawLogoSpritesOverwrite(int16_t y);
    static void drawLogoSpritesBSelfMasked(int16_t y);
    static void drawLogoSpritesBOverwrite(int16_t y);
    static bool animateBootLogo(void (&drawLogo)(int16_t), uint8_t frame_delay);
};

class Arduboy2 : public Arduboy2Base {
public:
    static void begin();
    static void clear();

    static void setCursor(int16_t x, int16_t y) { cursor_x = x; cursor_y = y; }
    static void setCursorX(int16_t x) { cursor_x = x; }
    static void setCursorY(int16_t y) { cursor_y = y; }
    static int16_t getCursorX() { return cursor_x; }
    static int16_t getCursorY() { return cursor_y; }
    static void setTextColor(uint8_t color) { text_color = color; }
    static uint8_t getTextColor() { return text_color; }
    static void setTextBackground(uint8_t color) { text_background = color; }
    static uint8_t getTextBackground() { return text_background; }
    static void setTextSize(uint8_t size) { text_size = size ? size : 1; }
    static uint8_t getTextSize() { return text_size; }
    static void setTextWrap(bool wrap) { text_wrap = wrap; }
    static bool getTextWrap() { return text_wrap; }

    static constexpr uint8_t getCharacterWidth(uint8_t size = 1) { return 5 * size; }
    static constexpr uint8_t getCharacterHeight(uint8_t size = 1) { return 8 * size; }
    static constexpr uint8_t getCharacterSpacing(uint8_t size = 1) { return size; }
    static constexpr uint8_t getLineSpacing(uint8_t = 1) { return 0; }

    static void drawChar(int16_t x, int16_t y, uint8_t c, uint8_t color, uint8_t bg,
                         uint8_t size)
        AVM_ARDUBOY2_WARNING(size && (size > 2 || color > WHITE || bg > WHITE),
            "drawChar with scaling or inversion renders in AVM guest code");
    size_t write(uint8_t c);
    size_t write(const uint8_t *buffer, size_t size);
    size_t write(const char *str) { return print(str); }
    size_t print(const char *str);
    size_t print(const char PROGMEM *str);
    size_t print(char c) { return write(c); }
    size_t print(unsigned char value, int base = DEC) { return print((unsigned long)value, base); }
    size_t print(int value, int base = DEC) { return print((long)value, base); }
    size_t print(unsigned int value, int base = DEC) { return print((unsigned long)value, base); }
    size_t print(long value, int base = DEC);
    size_t print(unsigned long value, int base = DEC);
    size_t println() { write('\r'); return write('\n') + 1; }
    template <class... Args>
    size_t println(Args... args)
    {
        const size_t count = print(args...);
        return count + println();
    }

    void bootLogo()
        AVM_ARDUBOY2_WARNING(true, "bootLogo animates without LED effects on AVM");
    AVM_ARDUBOY2_UNAVAILABLE("AVM does not decode the compressed Arduboy logo. Use bootLogo")
    void bootLogoCompressed();
    void bootLogoSpritesSelfMasked()
        AVM_ARDUBOY2_WARNING(true, "bootLogoSpritesSelfMasked animates without LED effects on AVM");
    void bootLogoSpritesOverwrite()
        AVM_ARDUBOY2_WARNING(true, "bootLogoSpritesOverwrite animates without LED effects on AVM");
    void bootLogoSpritesBSelfMasked()
        AVM_ARDUBOY2_WARNING(true, "bootLogoSpritesBSelfMasked animates without LED effects on AVM");
    void bootLogoSpritesBOverwrite()
        AVM_ARDUBOY2_WARNING(true, "bootLogoSpritesBOverwrite animates without LED effects on AVM");
    void bootLogoText()
        AVM_ARDUBOY2_WARNING(true, "bootLogoText animates without LED effects on AVM");
    void bootLogoExtra()
        AVM_ARDUBOY2_WARNING(true, "bootLogoExtra displays the saved unit name using Arduboy2 glyphs");
    static void setTextRawMode(bool raw) { text_raw = raw; }
    static bool getTextRawMode() { return text_raw; }
    AVM_ARDUBOY2_UNAVAILABLE("use setTextRawMode to select the Arduboy2 glyph set")
    static const uint8_t PROGMEM font5x7[];
    size_t print(double value, int digits = 2);
    size_t print(long double value, int digits = 2)
        AVM_ARDUBOY2_WARNING(true, "print formats long double through the AVM double overload")
    {
        return print(static_cast<double>(value), digits);
    }
    AVM_ARDUBOY2_UNAVAILABLE("AVM has no Arduino String; pass a C string")
    size_t print(const String &text);
    AVM_ARDUBOY2_UNAVAILABLE("AVM has no Arduino Printable")
    size_t print(const Printable &value);
    AVM_ARDUBOY2_UNAVAILABLE("AVM F() produces a program-space char pointer")
    size_t print(const __FlashStringHelper *text);

private:
    static void drawLogoText(int16_t y);
    static int16_t cursor_x, cursor_y;
    static uint8_t text_color, text_background, text_size;
    static bool text_wrap, text_raw;
};

#undef AVM_ARDUBOY2_UNAVAILABLE
#undef AVM_ARDUBOY2_WARNING

#endif
