#include <absim.hpp>
#include <absim_regs.hpp>
#include "avm_spi_observer.hpp"
#include <algorithm>
#include <array>
#include <cmath>
#include <fstream>
#include <iomanip>
#include <iostream>
#include <initializer_list>
#include <iterator>
#include <map>
#include <memory>
#include <sstream>
#include <stdexcept>
#include <vector>

using namespace absim;
namespace {
constexpr unsigned pending=0xa15, volume=0xa17, controls=0xa18, duties=0xa24,
    duty_spare=0xa27, phases=0xa28, noise=0xa2e, noise_spare=0xa30, notes=0xa31, sfxnotes=0xa41,
    music=0xa49, sfx=0xa53, update_controls=0xa5a, update_spare=0xa69, update=0xa6a,
    held_sample=0xa6b, rate=held_sample+1,
    music_loop=rate+1, recip=music_loop+1, musicvolume=recip+3,
    sfxvolume=musicvolume+1, fade_volume=sfxvolume+1, fade_song=fade_volume+1,
    update_recip=fade_song+3, private_end=update_recip+3,
    event_buffer=private_end+2, scratch_end=private_end+72;
// Four (increment, control) records and three duties, published as one packet.
constexpr unsigned packet_bytes=15;
// A live control byte: 255 stops a voice, otherwise the amplitude plus the waveform bits of a
// tonal voice (wave 0 pulse, 1 triangle, 2 saw).
uint8_t control_byte(unsigned channel, unsigned amp, unsigned wave) {
    if(amp==255) return 255;
    return uint8_t(amp|(channel<3 && wave ? (wave==2 ? 0x60u : 0x20u) : 0u));
}
void require(bool c, char const* m) { if(!c) throw std::runtime_error(m); }
// Ordered byte positions, shared by directed boundary and full-phase sweeps.
std::vector<unsigned> positions(std::initializer_list<unsigned> values) {
    std::vector<unsigned> result;
    for(auto value : values)
        if(value<=255 && std::find(result.begin(),result.end(),value)==result.end())
            result.push_back(value);
    return result;
}
std::vector<unsigned> threshold_positions(unsigned duty) {
    return positions({0,1,63,64,127,128,191,192,254,255,
        duty==0 ? 0 : duty-1,duty,std::min(duty+1,255u)});
}
uint16_t noise_next(uint16_t state) {
    auto shifted=uint16_t(state<<1);
    return uint16_t(shifted ^ (((shifted>>15) ^ (shifted>>14)) & 1));
}
uint16_t seed_state(unsigned seed) {
    auto high=uint8_t((seed<<4)|(seed>>4));
    return uint16_t(seed|(unsigned(high)<<8));
}
// A pulse sample is the high fraction of the sample interval, found with the voice's reciprocal
// floor(65536/increment), which is zero below 257. These mirror the interrupt's arithmetic.
uint8_t reciprocal(unsigned inc) { return inc>=257 ? uint8_t(65536u/inc) : 0; }
unsigned covered(unsigned x, unsigned recip) {
    // x*recip>>8 as two byte products, modulo 256 (the low product's low byte is dropped).
    return ((x>>8)*recip+(((x&255)*recip)>>8))&255;
}
// The signed value (-127..127) of a pulse voice before amplitude, after its phase moves from
// `before` by `inc`, for a duty threshold of `duty*256`.
int pulse_sample(uint16_t before, uint16_t inc, unsigned duty, unsigned recip) {
    unsigned phase=unsigned(before)+inc; bool wrap=phase>0xffff; phase&=0xffff;
    unsigned high=phase>>8, low=phase&255, fraction;
    if(wrap) fraction=covered(std::min(phase,duty<<8),recip);
    else if(high<duty) fraction=255;
    else {
        unsigned past=((high-duty)<<8)|low;
        fraction=past>=inc ? 0 : 255-covered(past,recip);
    }
    return int(fraction&0xfe)-127;
}
int output(int mix, unsigned master=32) {
    return std::clamp(128+int(std::floor((mix*int(master)+16)/32.)),0,255);
}
struct harness {
    std::unique_ptr<arduboy_t> e = std::make_unique<arduboy_t>();
    std::map<std::string,unsigned> symbols;
    unsigned cases=0;
    unsigned audio_commit_pc=0, seek_dispatch_pc=0, primary_table_pc=0;
    uint64_t isrmin=10000,isrmax=0,latencymax=0;
    uint64_t boot_cycles=0;
    bool freeze_commits=false;
    atmega32u4_t& c() { return e->core_state.cpu; }
    unsigned sym(char const* name) { return symbols.at(name)/2; }
    uint16_t word(unsigned a) { return uint16_t(c().data[a] | c().data[a+1]<<8); }
    void word(unsigned a, uint16_t v) { c().data[a]=uint8_t(v); c().data[a+1]=uint8_t(v>>8); }
    // The attenuated amplitude of a running voice, or 255 for a stopped one.
    unsigned amplitude(unsigned channel) {
        auto value=c().data[controls+3*channel+2];
        return value==255 ? 255 : value&31;
    }
    // Waveforms of the running tonal voices: bit ch for non-pulse, bit ch+3 for saw.
    unsigned waveforms() {
        unsigned result=0;
        for(unsigned ch=0;ch<3;++ch) {
            auto value=c().data[controls+3*ch+2];
            if(value==255) continue;
            if(value&0x20) result|=1u<<ch;
            if(value&0x40) result|=8u<<ch;
        }
        return result;
    }
    void control(unsigned channel, unsigned amp, unsigned duty=128, unsigned wave=0) {
        c().data[controls+3*channel+2]=control_byte(channel,amp,wave);
        if(channel<3) c().data[duties+channel]=uint8_t(duty);
    }
    bool boundary() { unsigned p=c().pc; return p>=primary_table_pc && p<primary_table_pc+1024 && (p-primary_table_pc)%4==0; }
    void tick(bool terminal_break=false) {
        // Isolated SYS tests inspect controls/phases without advancing oscillators.
        // Exercise their stopped-timer path; handoff tests use live interrupts.
        if(freeze_commits && c().pc==audio_commit_pc) {
            c().st(reg::addr::TIMSK1,0); c().st(reg::addr::TCCR1B,0);
        }
        // Ardens resets spi_done_cycle after delivering the byte to FX. The
        // CPU completion deadline remains in spi_transmit_zero_cycle until
        // its deferred peripheral update clears spi_busy.
        if(c().pc==seek_dispatch_pc)
            require(!c().spi_busy || c().spi_transmit_zero_cycle<=c().cycle_count,
                "FX deselected before speculative transfer completed");
        e->cycle(); c().update_all();
        require(!c().should_autobreak() || (terminal_break && c().autobreaks.test(AB_BREAK)), "native emulator fault");
    }
    template<class F> uint64_t until(F f, uint64_t limit=1000000) {
        auto start=c().cycle_count;
        while(!f() && c().cycle_count-start<limit) tick();
        if(!f()) {
            std::ostringstream error;
            error<<"native execution exceeded cycle limit at AVR byte PC 0x"<<std::hex<<c().pc*2<<" (started cycle "<<std::dec<<start<<")";
            throw std::runtime_error(error.str());
        }
        return c().cycle_count-start;
    }
    harness(char** args, bool isolated=true, unsigned expected_top=127) {
        std::ifstream listing(args[2]); require(bool(listing),"listing unavailable");
        for(std::string line; std::getline(listing,line);) {
            std::istringstream in(line); unsigned a; std::string name,token;
            if(!(in>>std::hex>>a)) continue;
            while(in>>token) name=token;
            symbols[name]=a;
        }
        primary_table_pc=sym("primary_table");
        audio_commit_pc=sym("audio_commit");
        seek_dispatch_pc=sym("seek_and_dispatch_func");
        e->reset();
        for(auto pair : {std::make_pair(args[1],"interpreter.hex"),std::make_pair(args[3],"fxdata.bin")}) {
            std::ifstream in(pair.first,std::ios::binary); require(bool(in),"input unavailable");
            auto error=e->load_file(pair.second,in); if(!error.empty()) throw std::runtime_error(error);
        }
        c().no_merged=true; c().autobreaks.reset();
        avm_test::observe_spi_writes(c());
        // Cover inherited timer clocks, interrupt enables and speaker ownership.
        c().st(reg::addr::TCCR1B, 10);
        c().st(reg::addr::TIMSK1, 2);
        c().st(reg::addr::TCCR3A, 128);
        c().st(reg::addr::TCCR3B, 10);
        c().st(reg::addr::TIMSK3, 2);
        c().data[reg::addr::TIFR1] |= 2;
        c().data[reg::addr::TIFR3] |= 2;
        c().st(reg::addr::PRR0, c().data[reg::addr::PRR0] |
            reg::bit::PRR0::PRTIM0 | reg::bit::PRR0::PRTIM1);
        c().pc=0; // test firmware reset vector, independently of bootloader fuses
        boot_cycles=until([&]{return boundary();},2000000);
        require(c().data[reg::addr::PLLFRQ]==0x6a,"PLL must clock Timer4 at 64 MHz");
        require(c().pll_num12==48,"emulator PLL frequency wrong");
        require(expected_top ? c().timer1.ocrNa==expected_top :
            (c().timer1.ocrNa==127 || c().timer1.ocrNa==255),"Timer1 TOP wrong");
        require(c().data[rate]==1,"synthesis must default to 16 kHz");
        require(c().data[music_loop]==0,"music looping must default to disabled");
        for(unsigned i=0;i<3;++i)
            require(c().data[recip+i]==0 && c().data[update_recip+i]==0,"pulse reciprocals must start at zero");
        require(c().data[reg::addr::TIMSK3] == 0 && c().data[reg::addr::TCCR3B] == 0 &&
            c().data[reg::addr::TCCR3A] == 0, "unused Timer3 must release its interrupt and speaker pin");
        require(!(c().data[reg::addr::PRR0] & (reg::bit::PRR0::PRTIM0 | reg::bit::PRR0::PRTIM1)),
            "Timer0/Timer1 power gates were not cleared");
        require(c().timer4.ocrNc==255,"Timer4 TOP wrong");
        require(c().data[volume]==128 && c().data[musicvolume]==255 && c().data[sfxvolume]==255,
            "default audio gains wrong");
        require(c().data[duty_spare]==0 && c().data[update_spare]==0,"reserved control bytes must start at zero");
        require(c().data[reg::addr::TC4H]==0,"Timer4 high byte must start at zero");
        require(word(noise)==1,"startup noise state must be 0x0001");
        require(private_end==0xa7a && scratch_end==0xac2,"audio SRAM boundaries changed");
        if(isolated) {
            c().st(reg::addr::TIMSK0,0); c().st(reg::addr::TCCR0B,0);
            quiet();
        }
    }
    uint64_t routine(char const* name, bool isr=false) {
        auto dest=sym("primary_table");
        c().push(uint8_t(dest)); c().push(uint8_t(dest>>8));
        c().pc=uint16_t(sym(name));
        if(isr) { c().data[reg::addr::SREG]&=0x7f; c().prev_sreg&=0x7f; }
        return until([&]{return c().pc==dest;});
    }
    // Tests set increments directly, so give each tonal voice the reciprocal the foreground would
    // have published with it, and stage one for a pending update.
    void sync_recips() {
        for(unsigned ch=0;ch<3;++ch) {
            auto live=reciprocal(word(controls+3*ch)), staged=reciprocal(word(update_controls+3*ch));
            c().data[recip+ch]=live; c().data[update_recip+ch]=staged;
        }
    }
    uint64_t synth_sample(bool sync=true) {
        if(sync) sync_recips();
        auto previous=c().data[held_sample];
        auto cycles=routine("timer1_compa_isr",true)+7;
        require(c().timer4.ocrNa_next==previous && c().data[reg::addr::TC4H]==0,
            "ISR did not output the held sample with a zero Timer4 high byte");
        isrmin=std::min(isrmin,cycles); isrmax=std::max(isrmax,cycles);
        return cycles;
    }
    void quiet() {
        c().st(reg::addr::TIMSK1,0); c().st(reg::addr::TCCR1B,0);
        routine("interp_delay_17"); // finish the interrupted bytecode transfer
        c().st(reg::addr::PORTD,uint8_t(c().data[reg::addr::PORTD]|2));
    }
    void asset(uint32_t addr, std::vector<uint8_t> const& data) {
        uint32_t base=uint32_t(word(0xa00))<<8;
        auto& flash=e->peripherals.fx;
        for(unsigned i=0;i<data.size();++i) {
            auto a=(base+addr+i)&0xffffff; auto s=a/4096;
            if(!flash.sectors[s]) { flash.sectors[s]=std::make_unique<w25q128_t::sector_t>(); flash.sectors[s]->fill(255); }
            (*flash.sectors[s])[a%4096]=data[i];
        }
    }
    uint64_t command(unsigned command, uint32_t ptr=0, unsigned value=0, bool synchronous=true, unsigned ticks=0) {
        if(synchronous) quiet();
        freeze_commits=synchronous;
        word(16,uint16_t(ptr)); word(18,uint16_t(ptr>>16)); word(20,uint16_t(value)); word(22,uint16_t(command));
        auto code=command&255;
        if(code==10) word(8,uint16_t(ticks));
        auto regs=c().data; auto flags=c().data[reg::addr::GPIOR0]; auto sp=c().sp();
        auto start=c().cycle_count;
        c().pc=uint16_t(sym("sys_audio_impl")); tick();
        until([&]{return boundary();});
        auto t=c().cycle_count-start;
        freeze_commits=false;
        for(unsigned i=2;i<24;++i) if(code!=9 || (i!=16 && i!=17))
            require(c().data[i]==regs[i],"audio SYS corrupted VM registers/PC/constants");
        require(c().data[28]==regs[28] && c().data[29]==regs[29],"audio SYS corrupted guest SP");
        require(c().data[reg::addr::GPIOR0]==flags,"audio SYS corrupted guest flags");
        require(c().sp()==sp,"audio SYS leaked native stack");
        require(c().data[reg::addr::SREG]&128,"audio SYS returned with interrupts disabled");
        return t;
    }
    uint64_t elapsed(unsigned n) {
        quiet(); c().data[pending]=uint8_t(n);
        auto regs=c().data; auto sp=c().sp();
        auto t=routine("audio_service_func");
        for(unsigned i=2;i<24;++i) require(c().data[i]==regs[i],"service corrupted VM state");
        require(c().data[28]==regs[28] && c().data[29]==regs[29],"service corrupted Y");
        require(c().data[reg::addr::GPIOR0]==regs[reg::addr::GPIOR0],"service corrupted guest flags");
        require(c().sp()==sp,"service leaked stack");
        require(c().data[reg::addr::SREG]&128,"service returned with interrupts disabled");
        return t;
    }
    static uint16_t increment(unsigned note) {
        // The runtime's direct-tone table, which carries the compiler's per-note tuning.
        static const uint16_t table[72]={
#include "../../runtime/lib/note_increments.inc"
        };
        if(note==128) return 0;
        if(note<24 || note>95) throw std::runtime_error("increment fixture note out of range");
        return table[note-24];
    }
    unsigned note_index(unsigned channel) {
        auto pitch=word(notes+4*channel);
        if(!pitch) return 128;
        for(unsigned note=24;note<=95;++note) if(increment(note)==pitch) return note-24;
        throw std::runtime_error("desired pitch is not a fixture MIDI increment");
    }
    unsigned sfx_note_index(unsigned slot) {
        auto pitch=word(sfxnotes+4*slot);
        if(!pitch) return 128;
        for(unsigned note=24;note<=95;++note) if(increment(note)==pitch) return note-24;
        throw std::runtime_error("SFX pitch is not a fixture MIDI increment");
    }
    uint64_t tone(uint32_t argument, unsigned amplitude, unsigned ticks=0) {
        auto note=argument>>16;
        auto pitch=note>=24 && note<=95 ? increment(note) : 0;
        return command(10,(uint32_t(pitch)<<16)|(argument&0xffff),amplitude,true,ticks);
    }
    static std::vector<uint8_t> midi_fixture(std::vector<uint8_t> const& data, bool effect=false) {
        require(!data.empty() && data[0]>=1 && data[0]<=15,"MIDI fixture ownership wrong");
        auto owner=data[0];
        if(effect) owner=uint8_t((owner&8)|((owner&4)>>1));
        require(!effect || (owner && !(owner&~10)),"SFX fixture must use voices 1/3");
        std::vector<uint8_t> out{owner};
        size_t i=1;
        while(i<data.size()) {
            auto delta=data.at(i++), mask=data.at(i++);
            out.push_back(delta);
            out.push_back(effect ? uint8_t(((mask&4)>>1)|(mask&8)|((mask&64)>>1)|(mask&128)) : mask);
            if(!mask) {
                auto cmd=data.at(i++); out.push_back(cmd);
                if(cmd) { out.insert(out.end(),data.begin()+i,data.end()); break; }
            } else {
                for(unsigned ch=0;ch<4;++ch) if(mask&(1u<<ch)) {
                    auto pitch=increment(data.at(i++));
                    out.push_back(uint8_t(pitch)); out.push_back(uint8_t(pitch>>8));
                }
                for(unsigned ch=0;ch<4;++ch) if(mask&(16u<<ch)) {
                    auto packed=data.at(i++);
                    out.push_back(uint8_t((packed&31)|(ch<3 ? 128 : 0)));
                    if(ch<3) out.push_back(uint8_t(128-32*((packed>>5)&3)));
                }
            }
        }
        return out;
    }
    void play_midi(std::vector<uint8_t> data, uint32_t addr=0x20000, bool effect=false, unsigned initial_ticks=1) {
        play(midi_fixture(data,effect),addr,effect,initial_ticks);
    }
    void play(std::vector<uint8_t> data, uint32_t addr=0x20000, bool effect=false, unsigned initial_ticks=1) {
        asset(addr,data); command(effect?1:0,addr); quiet();
        if(initial_ticks) elapsed(initial_ticks);
    }
    template<class F> void test(char const* name,F f) {
        command(7); command(14,0); command(13,0); command(5,32);
        command(11,255); command(12,255); quiet();
        try { f(); } catch(std::exception const& e2) { throw std::runtime_error(std::string(name)+": "+e2.what()); }
        ++cases;
    }
};
void sequence(harness& h) {
    h.test("zero-tick audio service and reserved audio commands",[&]{
        constexpr uint32_t song=0x20000, queued=0x21000;
        h.asset(song,harness::midi_fixture({1,0,0x11,60,31,255,0,1}));
        h.asset(queued,harness::midi_fixture({1,0,0x11,67,31,255,0,1}));
        auto inactive=h.elapsed(0);
        auto play=h.command(0xa500,song);
        h.elapsed(1);
        auto music_wait=h.word(music+3);
        auto tone=h.tone((69u<<16)|(64u<<8)|1u,17,3);
        auto fade=h.command(16,queued);
        auto before=h.c().data;
        auto unchanged=[&] {
            return std::equal(before.begin()+pending,before.begin()+private_end,h.c().data.begin()+pending);
        };
        auto active=h.elapsed(0);
        require(unchanged(),"zero elapsed changed active music, fade, or tone state");
        auto status=h.command(0xa509);
        require(h.word(16)==5 && unchanged(),"zero elapsed changed playback status or audio state");

        auto reserved=[&](unsigned code) {
            auto cycles=h.command(0xa500|code,song,2);
            require(unchanged(),"reserved audio command changed audio state");
            return cycles;
        };
        auto hole=reserved(15), above=reserved(21);
        for(unsigned code=22;code<=255;++code) reserved(code);
        h.c().data[pending]=1;
        h.command(255,song,2);
        require(!h.c().data[pending] && h.word(music+3)==music_wait-1 && h.word(sfx+3)==2 &&
            h.c().data[musicvolume]==254,"reserved audio command failed to service elapsed time");
        h.c().data[pending]=2;
        h.command(9);
        require(!h.c().data[pending] && h.word(16)==1 && h.c().data[musicvolume]==252,
            "status read occurred before servicing elapsed time");
        std::cout<<"zero-tick audio service (idle, active): "<<inactive<<", "<<active<<" cycles\n";
        std::cout<<"audio SYS cycles (play, status, direct tone, fade, command 15, command 21): "
            <<play<<", "<<status<<", "<<tone<<", "<<fade<<", "<<hole<<", "<<above<<'\n';
    });
    h.test("End follows the current music loop setting without restarting playback",[&]{
        std::vector<uint8_t> song{1,0,0x11,0x49,0x04,0x8c,64,2,0,1};
        h.play(song);
        h.elapsed(3);
        require(h.c().data[music+5]==0 && h.amplitude(0)==255,"music did not stop by default at End");
        h.command(14,1);
        require(h.c().data[music+5]==0,"enabling loops restarted ended music");
        h.play(song);
        h.word(phases,0xf123);
        h.elapsed(1);
        auto cursor=h.word(music), wait=h.word(music+3);
        h.command(14,0);
        require(h.word(music)==cursor && h.word(music+3)==wait && h.word(phases)==0xf123,
            "loop setting changed position, delay or oscillator phase");
        h.command(14,255);
        h.elapsed(2);
        require(h.c().data[music+5]==1 && h.word(music+3)==1,"nonzero setting did not rewind at End");
        h.elapsed(1);
        require(h.word(phases)==0xf123 && h.c().data[duties]==64,"rewind lost phase or initial controls");
        h.command(14,0);
        h.elapsed(2);
        require(h.c().data[music+5]==1,"disabling looping stopped the current pass early");
        h.elapsed(1);
        require(h.c().data[music+5]==0,"disabling looping did not stop at the next End");
        h.play(song);
        h.elapsed(2);
        h.command(14,1);
        h.elapsed(1);
        require(h.c().data[music+5]==1 && h.word(music+3)==1,"enabling loops during playback failed");
    });
    h.test("music loop policy persists across controls and never loops SFX",[&]{
        h.command(14,1);
        h.play({2,0,0x22,0x49,0x04,0x8c,64,2,0,1});
        h.command(3);
        h.command(14,0);
        h.command(14,1);
        h.elapsed(10);
        require(h.c().data[music+5]==2 && h.word(music+3)==3,"loop edits advanced paused music");
        h.command(4);
        h.play({2,0,0x22,0x66,0x05,0x8f,32,0,0,1},0x21000,true);
        h.elapsed(1);
        require(h.c().data[sfx+5]==0 && h.c().data[sfx+6]==0 && h.amplitude(1)==12,
            "SFX did not end and restore music while looping was enabled");
        h.command(2);
        h.command(7);
        h.command(6);
        require(h.c().data[music_loop]!=0,"stop or disable reset the music loop policy");
        h.play({1,0,1,0x49,0x04,0,0,1});
        h.elapsed(255);
        require(h.c().data[music+5]==1,"loop policy did not persist across play or catch-up");
    });
    h.test("all nine waveform transitions on all tonal channels at both rates",[&]{
        constexpr unsigned encoded[]={0,0x20,0x60};
        for(unsigned selected=0;selected<2;++selected) {
            h.command(13,selected);
            for(unsigned ch=0;ch<3;++ch) for(unsigned from : encoded) for(unsigned to : encoded) {
                auto p=uint8_t(1u<<ch), c=uint8_t(16u<<ch);
                h.play({p,0,uint8_t(p|c),0x23,1,uint8_t(0x80|from|12),64,
                    0,c,uint8_t(to|12),0,c,uint8_t(0x80|to|12),192,0,p,0,0,0,p,0x23,1,255,0,1});
                h.word(phases+2*ch,0xf123);
                auto check=[&](unsigned wave, unsigned duty) {
                    auto bits=(wave&32 ? p : 0) | (wave&64 ? p<<3 : 0);
                    require(h.amplitude(ch)==255 || (h.waveforms()&(9u<<ch))==bits,
                        "transition packed wrong waveform");
                    require(h.c().data[notes+4*ch+2]==(wave|12),"desired waveform bits lost");
                    require(h.c().data[duties+ch]==duty,"transition lost duty");
                    require(h.word(phases+2*ch)==0xf123,"waveform transition reset phase");
                };
                check(from,64);
                h.elapsed(1); check(to,64);
                require(h.amplitude(ch)==12,"transition lost amplitude");
                h.elapsed(1); check(to,192); // extension still consumes exactly one byte
                h.elapsed(1); check(to,192);
                require(h.amplitude(ch)==255,"rest did not silence saw voice");
                h.elapsed(1); check(to,192);
                require(h.amplitude(ch)==12,"pitch-only update lost waveform/volume");
            }
        }
    });
    h.test("all waveform owners restore current music across hidden changes and loops",[&]{
        constexpr unsigned encoded[]={0,0x20,0x60};
        for(unsigned music_wave : encoded) for(unsigned effect_wave : encoded) {
            h.command(14,1);
            h.play({7,0,0x77,1,1,2,2,3,3,0xec,64,uint8_t(0x80|music_wave|12),32,0xac,192,
                0,0x20,0x6c,0,0x20,0x2c,0,0,1});
            auto music_bits=(music_wave&32 ? 2u : 0) | (music_wave&64 ? 16u : 0);
            require(h.waveforms()==(13|music_bits),"foreground physical packing wrong");
            h.play({2,0,34,0,0x10,uint8_t(0x80|effect_wave|15),96,4,0,1},0x21000,true);
            auto sfx_bits=(effect_wave&32 ? 2u : 0) | (effect_wave&64 ? 16u : 0);
            auto check=[&]{require(h.waveforms()==(13|sfx_bits),"hidden music leaked waveform into SFX");};
            check();
            require(h.c().data[notes+6]==0x6c,"hidden music saw update lost");
            h.elapsed(1); check();
            require(h.c().data[notes+6]==0x2c,"hidden music triangle update lost");
            h.elapsed(2); check(); // loop + initial event while overridden
            require(h.c().data[notes+6]==(music_wave|12),"hidden loop did not restore initial waveform");
            h.elapsed(2);
            require(!h.c().data[sfx+6] && h.waveforms()==15 && h.c().data[duties+1]==32,
                "SFX End failed to restore latest music triangle");
            h.command(13,1); require(h.waveforms()==15,"rate change lost restored waveform");
            h.command(3); h.command(4);
            require(h.waveforms()==15,"pause/resume lost restored waveform");
            h.tone((69u<<16)|(128u<<8)|0,12);
            require(h.amplitude(0)==12 && !(h.waveforms()&9),"direct pulse tone inherited saw bits");
            // The tone's own waveform and duty come from r6 bit 5 and r4 high byte.
            h.tone((69u<<16)|(200u<<8)|1,12);
            require(h.amplitude(1)==12 && !(h.waveforms()&2) && h.c().data[duties+1]==200,
                "direct pulse tone wrong waveform or duty");
            h.tone((69u<<16)|(200u<<8)|1,12|32);
            require((h.waveforms()&2) && !(h.waveforms()&16),"direct triangle tone did not select triangle");
            h.command(8); require(h.waveforms()==15,"direct tone release lost saw music");
        }
    });
    h.test("every legal tonal control encoding and extension decodes through subsequent events",[&]{
        for(unsigned ch=0;ch<3;++ch) for(unsigned control=0;control<256;++control) {
            if((control&0x60)==0x40) continue; // rejected by the compiler
            auto p=uint8_t(1u<<ch), c=uint8_t(16u<<ch);
            std::vector<uint8_t> data{p,0,uint8_t(p|c),1,1,uint8_t(control)};
            if(control&128) data.push_back(37);
            data.insert(data.end(),{0,p,2,2,255,0,1});
            h.play(data);
            require(h.c().data[music+5]==1 && h.c().data[notes+4*ch+2]==(control&127),
                "legal tonal control rejected or truncated");
            h.elapsed(1);
            require(h.word(notes+4*ch)==0x202,"extended control desynchronized following pitch");
        }
    });
    h.test("waveform changes retain duty and phase on each tonal voice and loops",[&]{
        for(unsigned ch=0;ch<3;++ch) {
            auto pitchbit=uint8_t(1u<<ch), controlbit=uint8_t(16u<<ch);
            h.command(14,1);
            h.play({pitchbit,0,uint8_t(pitchbit|controlbit),0x23,0x01,0x8c,64,
                0,controlbit,0x2c,0,controlbit,0xac,192,0,controlbit,12,0,0,1});
            h.word(phases+2*ch,0xf123);
            auto check=[&](unsigned flags, unsigned duty) {
                require((h.waveforms()&pitchbit)==flags,"wave selection did not persist");
                require(h.c().data[duties+ch]==duty,"wave change lost retained duty");
                require(h.word(phases+2*ch)==0xf123,"wave/control/loop reset oscillator phase");
                require(h.amplitude(ch)==12,"wave change lost amplitude");
            };
            check(0,64);
            h.elapsed(1); check(pitchbit,64);
            h.elapsed(1); check(pitchbit,192);
            h.elapsed(1); check(0,192);
            h.elapsed(2); check(0,64); // loop's first event explicitly restores pulse
            h.command(3); require(h.amplitude(ch)==255,"pause did not silence triangle owner");
            h.command(4); check(0,64);
        }
    });
    h.test("waveform ownership, hidden music restoration, rates and direct-tone defaults",[&]{
        h.command(14,1);
        h.play({7,0,0x77,1,1,2,2,3,3,0xac,64,0x8c,32,0xac,192,
            1,0x20,0x2c,255,0,1});
        require(h.waveforms()==5,"independent initial waveforms wrong");
        h.play({2,0,34,0x00,0x10,0x8f,96,4,0,1},0x21000,true);
        require(h.waveforms()==5,"pulse SFX changed another voice waveform");
        h.elapsed(1);
        require(h.c().data[notes+6]==0x2c && h.waveforms()==5,
            "hidden music waveform did not advance independently");
        h.elapsed(4);
        require(h.waveforms()==7 && h.c().data[duties+1]==32,
            "SFX End lost current music waveform or duty");
        for(unsigned selected : {1u,0u}) {
            h.command(13,selected);
            require(h.waveforms()==7,"rate change lost waveform");
        }
        h.play({2,0,34,0x00,0x10,0xaf,96,255,0,1},0x21000,true);
        require(h.waveforms()==7,"triangle SFX selection lost");
        // Pausing stops the music voices, leaving only the effect's triangle running.
        h.command(3); require(h.waveforms()==2 && h.amplitude(1)==15,"pause changed SFX waveform");
        h.command(4);
        for(unsigned ch=0;ch<3;++ch) {
            h.tone((69u<<16)|(128u<<8)|ch,12);
            require(h.amplitude(ch)==12 && !(h.waveforms()&(1u<<ch)),"direct tone inherited triangle");
            h.command(8);
            require(h.waveforms()==7,"direct-tone release lost music waveform");
        }
        h.command(7);
        for(unsigned ch=0;ch<4;++ch) require(h.amplitude(ch)==255,"stop left a voice audible");
    });
    h.test("music and SFX variable controls, every physical mask and cursor",[&]{
        for(unsigned owner=1;owner<=3;++owner) for(unsigned flags=1;flags<16;++flags) {
            if(((flags&3)|(flags>>2))&~owner) continue;
            h.command(8);
            h.command(14,1);
            h.play_midi({15,0,255,60,64,67,36,7,8,9,10,255,0,1});
            auto melody=h.word(controls), bass=h.word(controls+6);
            auto harmony=h.word(controls+3), percussion=h.word(controls+9);
            std::vector<uint8_t> bytes{uint8_t((owner&1 ? 2 : 0)|(owner&2 ? 8 : 0)),0,
                uint8_t(((flags&1)<<1)|((flags&2)<<2)|((flags&4)<<3)|((flags&8)<<4))};
            if(flags&1) bytes.insert(bytes.end(),{0x85,0x0e});
            if(flags&2) bytes.insert(bytes.end(),{0x34,0x12});
            if(flags&4) bytes.insert(bytes.end(),{0x8c,32});
            if(flags&8) bytes.insert(bytes.end(),{0x8d,37});
            bytes.push_back(3);
            auto terminal=bytes.size();
            bytes.insert(bytes.end(),{0,1,255,255});
            h.play(bytes,0x2fffa,true,0);
            auto service_cycles=h.elapsed(1);
            if(owner==3 && flags==15)
                std::cout<<"maximum extended SFX service: "<<service_cycles<<" cycles\n";
            require(h.c().data[sfx+6]==((owner&1 ? 2 : 0)|(owner&2 ? 8 : 0)),"SFX slot mask wrong");
            require(h.word(sfx)==uint16_t(0xfffa+terminal) && h.c().data[sfx+2]==3,
                "extended SFX cursor did not cross 64 KB correctly");
            require(h.word(controls)==melody && h.word(controls+6)==bass && h.amplitude(2)==9,
                "sequenced SFX stole melody or bass");
            require(h.word(controls+3)==(owner&1 ? (flags&1 ? 7434 : 0) : harmony),"tonal slot must steal voice 1");
            require(h.word(controls+9)==(owner&2 ? (flags&2 ? 9320 : 0) : percussion),"noise slot route wrong");
            if(flags&4) require(h.c().data[duties+1]==32,"SFX duty extension lost");
            if(flags&8) require(h.word(noise)==seed_state(37),"SFX seed extension lost");
            h.elapsed(4);
            require(h.c().data[sfx+6]==0 && h.word(controls+3)==harmony && h.word(controls+9)==percussion,
                "SFX End did not restore current music");
        }
    });
    h.test("hidden harmony advances and duty restores under SFX and gains",[&]{
        h.command(14,1);
        h.play({15,0,255,0x00,0x04,0x00,0x05,0x00,0x06,0x00,0x07,
            7,0x88,64,9,10,2,0x22,0x00,0x09,0x8d,192,99,0,1});
        h.play({2,0,34,0x00,0x10,0x9f,32,7,0,1},0x21000,true);
        h.command(11,64); h.command(12,96);
        require(h.amplitude(1)==12 && h.amplitude(2)==2 && h.c().data[volume]==32,
            "individual attenuation changed the wrong owner or master gain");
        h.elapsed(2);
        require(h.word(notes+4)==0x900 && h.c().data[notes+7]==192,"hidden harmony stopped advancing");
        require(h.c().data[duties+1]==32 && h.word(controls+3)==0x2000,"hidden music leaked into SFX");
        h.command(12,0);
        require(h.amplitude(1)==255 && h.c().data[sfx+6]==2 && h.c().data[volume]==32,"muting SFX released the harmony or changed master gain");
        h.elapsed(6);
        require(h.word(controls+3)==0x1200 && h.amplitude(1)==3 && h.c().data[duties+1]==192,
            "SFX release lost current music pitch/volume/duty/gain");
        for(unsigned ch=0;ch<4;++ch) {
            h.tone((69u<<16)|(128u<<8)|ch,17);
            require(h.c().data[sfx+6]==(1u<<ch) && h.amplitude(ch)==255,"direct tone routing or SFX mute wrong");
            h.command(12,32);
            require(h.amplitude(ch)==2,"direct tone did not retain SFX attenuation");
            if(ch<3) require(h.c().data[duties+ch]==128,"direct tone did not default to 50 percent");
            h.command(12,0);
        }
    });
    h.test("all duty values preserve pitch phase and volume-only retained duty",[&]{
        for(unsigned ch=0;ch<3;++ch) {
            h.play({uint8_t(1u<<ch),0,uint8_t(1u<<ch),0x34,0x12,255,0,1});
            for(unsigned duty=0;duty<256;++duty) {
                h.word(phases+2*ch,uint16_t(0xf321+ch));
                h.play({uint8_t(1u<<ch),0,uint8_t(17u<<ch),0x34,0x12,0x8c,uint8_t(duty),
                    0,uint8_t(16u<<ch),7,255,0,1});
                require(h.c().data[duties+ch]==duty && h.word(controls+3*ch)==0x2468,
                    "duty update lost pitch or threshold");
                h.elapsed(1);
                require(h.c().data[duties+ch]==duty && h.amplitude(ch)==7 && h.word(phases+2*ch)==0xf321+ch,
                    "volume-only change reset duty or phase");
            }
        }
    });
    h.test("maximum music extension event and loop restoration",[&]{
        h.command(14,1);
        h.play({15,0,255,1,0,2,0,3,0,4,0,0x87,0,0x88,255,0x89,128,0x8a,63,
            0,0x70,0x87,32,0x88,64,0x89,192,0,0,1},0x2fff8,false,0);
        std::cout<<"maximum extended music service: "<<h.elapsed(1)<<" cycles\n";
        require(h.word(music)==12 && h.c().data[music+2]==3 && h.word(music+3)==1,
            "18-byte music read-ahead or 24-bit cursor wrong");
        require(h.c().data[duties]==0 && h.c().data[duties+1]==255 && h.word(noise)==seed_state(63),
            "simultaneous duty/seed controls lost");
        h.elapsed(1);
        require(h.c().data[duties]==32 && h.c().data[duties+2]==192,"multiple duty controls lost");
        h.elapsed(1); h.elapsed(1);
        require(h.c().data[duties]==0 && h.c().data[duties+1]==255,"loop did not restore initial duty");
    });
    h.test("music and SFX share the ownership byte and physical field masks",[&]{
        std::vector<uint8_t> bytes{2,0,0x22,0x85,0x0e,0x8c,64,0,0,1};
        for(bool effect : {false,true}) {
            h.command(7);
            h.play(bytes,0x20000,effect);
            require(h.word(controls+3)==7434 && h.amplitude(1)==12 && h.c().data[duties+1]==64,
                "common stream format lost voice-1 pitch, volume, or duty");
            auto stream=effect ? sfx : music;
            require(h.c().data[stream+6]==2 && h.word(stream)==8,
                "common ownership header or consumed cursor wrong");
            h.elapsed(1);
            require(h.c().data[stream+5]==0 && h.amplitude(1)==255,
                "common stream End failed");
        }
    });
    h.test("noise-only reseeds repeat deterministically without pitch changes",[&]{
        h.play({8,0,0x88,0x00,0x40,0x8a,37,0,0x80,0x8a,37,0,8,0x01,0x40,255,0,1});
        std::array<uint8_t,32> expected;
        for(auto& value : expected) { h.synth_sample(); value=h.c().data[held_sample]; }
        h.elapsed(1);
        require(h.word(noise)==seed_state(37),"seed-only update was lost");
        for(auto value : expected) { h.synth_sample(); require(h.c().data[held_sample]==value,"noise retrigger is not reproducible"); }
        auto state=h.word(noise);
        h.elapsed(1);
        require(h.word(noise)==state && h.word(controls+9)==0x8002,"ordinary noise pitch reseeded state");
    });
    h.test("hidden music seeds never disturb SFX or replay on release",[&]{
        h.command(14,1);
        h.play({8,0,0x88,0x00,0x20,0x8a,37,1,0x80,0x87,41,1,0x80,0x86,43,1,0x80,0x85,47,255,0,1});
        h.play({8,0,136,0x00,0x40,0x8f,11,3,0,1},0x21000,true);
        h.word(noise,0x1234);
        h.elapsed(1);
        require(h.word(noise)==0x1234 && h.amplitude(3)==15,
            "hidden music reseeded audible noise SFX");
        h.elapsed(3);
        require(h.c().data[sfx+6]==0 && h.amplitude(3)==6 && h.word(noise)==0x1234,
            "SFX release replayed a stale music reseed");
        h.elapsed(2);
        require(h.word(noise)==seed_state(47) && h.amplitude(3)==5,
            "future music reseed did not resume");
    });
    h.test("tonal-only SFX End preserves simultaneous audible music reseed",[&]{
        h.play({8,0,0x88,0x00,0x20,0x8a,37,1,0x80,0x87,41,255,0,1});
        h.play({2,0,2,0x00,0x10,0,0,1},0x21000,true);
        h.word(noise,seed_state(11));
        h.elapsed(1);
        require(h.c().data[sfx+6]==0 && h.word(noise)==seed_state(41) && h.amplitude(3)==7,
            "tonal-only SFX End discarded music retrigger");
    });
    h.test("raw pitch precision and phase-preserving modulation",[&]{
        h.play({1,0,0x11,0x85,0x0e,0x0c,0,1,0x91,0x0e,0,0,1});
        require(h.word(notes)==3717 && h.word(controls)==7434,"raw pitch was quantized or truncated");
        h.word(phases,0xf321);
        h.elapsed(1);
        require(h.word(controls)==7458 && h.word(phases)==0xf321 && h.amplitude(0)==12,
            "pitch-only modulation reset phase or lost control");
        h.elapsed(1);
        require(h.amplitude(0)==255,"raw-pitch stream did not terminate");
        h.command(10,(uint32_t(4567)<<16)|1u,17);
        require(h.word(controls+3)==9134 && h.amplitude(1)==17,
            "internal direct-tone entry lost the increment high byte or channel");
    });

    h.test("independent music and SFX fades preserve master gain and ownership",[&]{
        h.play_midi({15,0,255,60,64,67,36,7,11,15,19,255,0,1});
        h.play_midi({12,0,0xcc,69,36,21,13,255,0,1},0x21000,true);
        auto musicwait=h.word(music+3), effectwait=h.word(sfx+3);
        for(unsigned ch=0;ch<4;++ch) h.word(ch==3 ? noise : phases+2*ch,1234+ch);
        h.command(11,128);
        require(h.amplitude(0)==4 && h.amplitude(1)==21 && h.amplitude(2)==8 && h.amplitude(3)==13,
            "music fade changed SFX or rounded incorrectly");
        h.command(11,0); h.command(12,0);
        for(unsigned ch=0;ch<4;++ch) {
            require(h.amplitude(ch)==255 && h.word(ch==3 ? noise : phases+2*ch)==1234+ch,
                "mute did not stop the voice, or reset its oscillator");
            require(h.c().data[notes+4*ch+2]==7+4*ch,"fade changed desired music volume");
        }
        require(h.c().data[sfx+6]==10 && h.word(music+3)==musicwait && h.word(sfx+3)==effectwait,
            "fade changed SFX ownership or playback time");
        h.command(11,255); h.command(12,128);
        require(h.amplitude(0)==7 && h.amplitude(1)==11 && h.amplitude(2)==15 && h.amplitude(3)==7,
            "independent fade restoration wrong");
        require(h.c().data[volume]==32,"individual fade changed the master gain");
        h.command(5,128);
        require(h.amplitude(1)==11 && h.c().data[musicvolume]==255 && h.c().data[sfxvolume]==128,
            "master gain changed individual attenuation");
        h.command(8);
        require(h.amplitude(1)==11 && h.amplitude(3)==19,"SFX release restored the wrong music volume");
        h.command(7);
        h.tone((69u<<16)|(128u<<8)|1u,17);
        require(h.amplitude(1)==9 && h.c().data[volume]==128,
            "direct tone did not retain SFX attenuation across disable");
    });
    h.test("asynchronous music fade saves gain, catches up and preserves SFX",[&]{
        auto start=[&] { return h.word(music+7)|(unsigned(h.c().data[music+9])<<16); };
        constexpr unsigned queued=0x12fffd;
        h.asset(queued,{1,0,0x11,0x35,0x07,31,255,0,1});
        for(unsigned gain : {0u,7u,255u}) {
            h.command(11,gain);
            h.play_midi({1,0,0x11,60,31,255,0,1});
            h.tone((69u<<16)|(128u<<8)|1u,17);
            h.word(phases,1234);
            h.command(16,queued);
            require(h.c().data[fade_volume]==gain && h.word(fade_song)==0xfffd &&
                h.c().data[fade_song+2]==0x12,"fade did not save gain and full 24-bit song pointer");
            if(gain) {
                require(start()==0x20000 && h.c().data[musicvolume]==gain,"fade blocked or started the song immediately");
                h.elapsed(0);
                require(h.c().data[musicvolume]==gain,"zero elapsed time advanced a fade");
                h.elapsed(1);
                require(h.c().data[musicvolume]==gain-1 && h.amplitude(0)==(31*(gain-1)+127)/255,
                    "fade did not decrement one gain step per control tick");
                h.elapsed(gain-2);
                require(h.c().data[musicvolume]==1 && start()==0x20000,"fade catch-up changed its slope");
                h.elapsed(1);
            }
            require(!h.c().data[fade_volume] && start()==queued && h.c().data[musicvolume]==gain,
                "fade did not restore gain and start the queued song");
            h.elapsed(1);
            require(h.amplitude(0)==(gain ? (31*gain+127)/255 : 255) && h.word(phases)==1234,
                "queued play lost gain or reset phase");
            require(h.amplitude(1)==17 && h.c().data[sfx+6]==2 && h.c().data[volume]==32 &&
                h.c().data[sfxvolume]==255,"music fade changed SFX or master gain");
        }
        h.command(11,7); h.command(16,0x20000); h.elapsed(2);
        h.word(16,uint16_t(queued)); h.word(18,uint16_t(queued>>16)); h.word(22,16);
        h.c().pc=uint16_t(h.sym("sys_audio_impl")); h.tick();
        h.until([&]{return h.c().pc==h.sym("audio_queue_fade");});
        h.tick(); // Replace just the low byte, then interrupt before the rest.
        require(h.c().data[fade_song]==0xfd && h.word(fade_song+1)==0x0200,
            "queue fixture did not expose a partially written 24-bit pointer");
        auto resume=h.c().pc;
        h.c().push(uint8_t(resume)); h.c().push(uint8_t(resume>>8));
        h.c().data[reg::addr::SREG]&=0x7f; h.c().prev_sreg&=0x7f;
        h.c().pc=uint16_t(h.sym("timer1_compa_isr"));
        h.until([&]{return h.c().pc==resume;});
        require(start()==queued && h.c().data[fade_volume]==7 && h.c().data[musicvolume]==5,
            "sample ISR consumed a partially replaced fade queue");
        h.until([&]{return h.boundary();});
        require(h.c().data[fade_volume]==7 && h.c().data[musicvolume]==5,
            "replacement queue changed the original gain or fade progress");
        h.elapsed(7);
        require(start()==queued && h.c().data[musicvolume]==7 && h.word(music+3)==255,
            "queued song did not consume remaining catch-up time");
        for(unsigned cancel : {0u,2u}) {
            h.command(16,0x20000); h.command(cancel,queued);
            require(!h.c().data[fade_volume],"play/stop did not cancel the queued song");
        }
        h.command(11,173); h.play_midi({1,0,0x11,60,31,255,0,1});
        h.command(16,queued); h.elapsed(11);
        require(h.c().data[musicvolume]==162,"disable fixture did not lower music attenuation");
        h.command(7);
        require(!h.c().data[fade_volume] && !h.c().data[music+5] &&
            h.c().data[musicvolume]==173,"disable did not cancel the fade and restore attenuation");
        h.command(7);
        require(h.c().data[musicvolume]==173,"disable without a fade changed attenuation");
    });
    h.test("default gain uses nearly the complete pin amplitude",[&]{
        h.command(5,128);
        h.play_midi({1,0,0x11,60,31,255,0,1});
        require(h.amplitude(0)==31,"shared gain changed the channel volume");
        h.word(phases,0); h.word(controls,0); h.synth_sample();
        require(h.c().data[held_sample]==252,"default gain did not approach the positive pin limit");
    });
    h.test("combined update timing",[&]{
        for(unsigned count : {1,4}) {
            auto mask=uint8_t((1u<<count)-1);
            std::vector<uint8_t> bytes{mask,0,mask};
            for(unsigned ch=0;ch<count;++ch) bytes.push_back(uint8_t(60+ch));
            bytes.insert(bytes.end(),{3,uint8_t(mask | (mask<<4))});
            for(unsigned ch=0;ch<count;++ch) bytes.push_back(uint8_t(61+ch));
            for(unsigned ch=0;ch<count;++ch) bytes.push_back(uint8_t(7+ch));
            bytes.insert(bytes.end(),{9,0,1});
            h.play_midi(bytes);
            auto cycles=h.elapsed(4);
            for(unsigned ch=0;ch<count;++ch)
                require(h.amplitude(ch)==7+ch && h.note_index(ch)==37+ch,
                    "combined note/volume update wrong");
            std::cout<<count<<"-channel note+volume service: "<<cycles<<" cycles\n";
        }
    });
    h.test("volume-only and continue timing",[&]{
        h.play_midi({15,0,15,60,64,67,36,3,0xf0,7,8,9,10,9,0,1});
        for(unsigned ch=0;ch<4;++ch) h.word(ch==3 ? noise : phases+2*ch,uint16_t(1234+ch));
        auto cycles=h.elapsed(4);
        for(unsigned ch=0;ch<4;++ch)
            require(h.word(ch==3 ? noise : phases+2*ch)==1234+ch && h.amplitude(ch)==7+ch,
                "volume-only update changed phase or lost amplitude");
        std::cout<<"4-channel volume-only service: "<<cycles<<" cycles\n";
        h.play_midi({1,0,1,60,3,0,0,9,0,1});
        h.word(phases,1234);
        cycles=h.elapsed(4);
        require(h.word(phases)==1234 && h.amplitude(0)==24,"continue changed oscillator");
        std::cout<<"continue service: "<<cycles<<" cycles\n";
    });
    h.test("progression/rest/long delta",[&]{
        h.play_midi({15,0,15,60,64,67,36,4,1,0x80,255,0,0,43,2,65,0,0,1});
        require(h.note_index(0)==36 && h.note_index(1)==40,"simultaneous notes wrong");
        require(h.word(controls)>0 && h.word(controls+3)>0 && h.word(controls+6)>0 && h.word(controls+9)>0,"four voices missing");
        auto sparse=h.elapsed(3); require(h.word(music+3)==2,"sparse countdown wrong");
        std::cout<<"sparse tick service: "<<sparse<<" cycles\n";
        auto event=h.elapsed(2); require(h.amplitude(0)==255,"note off wrong");
        std::cout<<"note-off service: "<<event<<" cycles\n";
        require(h.word(music+3)==256,"256-tick delta wrong");
        h.elapsed(255); require(h.word(music+3)==1,"large catch-up wrong");
        h.elapsed(1); require(h.word(music+3)==44 && h.note_index(0)==0x80,"continue changed state or delay");
        h.elapsed(44); require(h.note_index(1)==41 && h.c().data[music+5]==1,"long wait update wrong");
        h.elapsed(1); require(h.c().data[music+5]==0,"end of song wrong");
    });
    h.test("positive delta loop and dense catch-up",[&]{
        h.command(14,1);
        h.play_midi({1,0,1,60,0,1,61,0,0,1},0x20000,false,0);
        require(h.word(music+3)==1 && h.amplitude(0)==255,"first note started before its delay");
        h.elapsed(1); require(h.note_index(0)==36,"0x00 did not wait one tick");
        h.elapsed(1); require(h.note_index(0)==37,"second one-tick update wrong");
        h.elapsed(1); require(h.word(music+3)==1 && h.note_index(0)==37,"loop should retain state until next update");
        h.elapsed(255); require(h.c().data[music+5]==1 && h.word(music+3)==1,"dense positive-time loop failed");
    });
    h.test("256-tick initial delay",[&]{
        h.play_midi({1,255,1,60,0,0,1},0x20000,false,0);
        require(h.word(music+3)==256 && h.amplitude(0)==255,"initial 0xff delay wrong");
        h.elapsed(255);
        require(h.word(music+3)==1 && h.amplitude(0)==255,"maximum delay fired early");
        h.elapsed(1);
        require(h.amplitude(0)==24 && h.note_index(0)==36,"maximum delay did not fire");
        h.elapsed(1); require(h.c().data[music+5]==0,"end command did not consume one tick");
    });
    h.test("continue-only timed loop",[&]{
        h.command(14,1);
        h.play_midi({1,0,0,0,0,0,1});
        h.word(phases,1234);
        h.elapsed(255);
        require(h.c().data[music+5]==1 && h.word(music+3)==1,"continue/loop catch-up failed");
        require(h.word(phases)==1234 && h.note_index(0)==0x80,"continue/loop changed channel state");
    });

    h.test("pause/resume/volume/stop/change",[&]{
        h.command(14,1);
        h.play_midi({1,0,1,60,9,1,61,9,0,1});
        h.command(3); h.elapsed(25); require(h.word(music+3)==10 && h.amplitude(0)==255,"pause wrong");
        h.command(9); require(h.word(16)==2,"paused status wrong");
        h.command(4); h.elapsed(3); require(h.word(music+3)==7 && h.amplitude(0)==24,"resume wrong");
        h.command(5,16);
        require(h.c().data[volume]==16 && h.amplitude(0)==24 && h.c().data[notes+2]==24,
            "shared gain changed a channel volume");
        h.word(phases,0); h.word(controls,0);
        h.synth_sample();
        require(h.c().data[held_sample]==140,"master gain output wrong");
        h.command(2); require(h.amplitude(0)==255,"stop wrong");
        h.command(4); require(h.c().data[music+5]==0,"resume resurrected stopped stream");
        h.command(5,32); h.play_midi({1,0,1,70,9,0,1}); require(h.note_index(0)==46,"song change wrong");
        h.tone( (69u<<16)|(128u<<8)|2u, 31); // r4 duty and channel, r5 note, r6 amplitude
        require(h.c().data[sfx+6]==4 && h.amplitude(2)==31,"direct tone ownership/amplitude wrong");
        require(h.word(controls+6)==2*h.increment(69),"direct tone tuning wrong");
        h.elapsed(255); require(h.word(controls+6)==2*h.increment(69),"direct tone advanced a stream");
        h.command(8); require(h.amplitude(2)==255,"direct tone did not release");
    });
    h.test("direct tone countdown, ownership restoration and replacement",[&]{
        for(unsigned rate : {0u,1u}) {
            h.command(13,rate);
            h.play({2,0,34,0x00,0x10,0xaf,96,1,0x20,0x2c,255,0,1});
            h.tone((69u<<16)|(64u<<8)|1u,17,3);
            h.elapsed(0);
            require(h.word(sfx+3)==3,"zero elapsed consumed tone duration");
            h.elapsed(1);
            require(h.word(sfx+3)==2 && h.amplitude(1)==17,"tone expired early");
            h.elapsed(2);
            require(!h.c().data[sfx+5] && !h.c().data[sfx+6] && h.amplitude(1)==12
                && (h.waveforms()&2) && h.c().data[duties+1]==96,
                "tone expiry did not restore current music controls");
            h.command(3);
            h.tone((69u<<16)|(128u<<8)|1u,17|32,256);
            h.elapsed(255);
            require(h.word(sfx+3)==1 && h.amplitude(1)==17,"16-bit tone duration truncated");
            h.elapsed(8);
            require(!h.c().data[sfx+5] && h.amplitude(1)==255 && h.c().data[music+5]==2,
                "tone catch-up failed while music paused");
            h.tone((69u<<16)|(128u<<8)|1u,17,65535);
            for(unsigned i=0;i<256;++i) h.elapsed(255);
            require(h.word(sfx+3)==255,"maximum tone duration truncated");
            h.elapsed(255);
            require(!h.c().data[sfx+5],"maximum tone duration failed to expire");
            h.tone((69u<<16)|(128u<<8)|1u,17,1);
            h.tone((69u<<16)|(128u<<8)|1u,20);
            h.elapsed(255);
            require(h.amplitude(1)==20,"latched replacement inherited duration");
            h.tone((69u<<16)|(128u<<8)|1u,17,1);
            h.play({2,0,34,0x00,0x10,15,4,0,1},0x21000,true);
            h.elapsed(1);
            require(h.c().data[sfx+5]==1 && h.amplitude(1)==15,"SFX replacement inherited countdown");
            h.command(8); h.elapsed(10);
            require(!h.c().data[sfx+5],"stop resurrected countdown");
            h.tone((69u<<16)|(128u<<8)|1u,17,1);
            h.command(7); h.command(6); h.elapsed(10);
            require(!h.c().data[sfx+5],"disable resurrected countdown");
        }
    });
    h.test("retained volume and phase across pitch updates",[&]{
        h.play_midi({1,0,0x11,60,31,3,0x10,7,3,1,60,9,0,1});
        require(h.amplitude(0)==31,"note did not retain explicit volume");
        h.word(phases,1234); h.elapsed(4); require(h.amplitude(0)==7 && h.word(phases)==1234,"volume retriggered oscillator");
        h.elapsed(4); require(h.word(phases)==1234,"pitch update reset phase");
    });



    h.test("event reads across address boundaries",[&]{
        std::vector<uint8_t> bytes{1};
        for(int i=0;i<60;++i) bytes.insert(bytes.end(),{0,1,uint8_t(36+i%60)});
        bytes.insert(bytes.end(),{255,0,1});
        h.command(14,1);
        for(auto address : {0xfff0u,0x1fff0u,0x7fff0u}) {
            h.play_midi(bytes,address); h.elapsed(59);
            require(h.note_index(0)==uint8_t(12+59%60),"address boundary byte corruption");
            require(h.word(music+3)==256,"max delta wrong");
            h.elapsed(255); require(h.word(music+3)==1,"max delta subtraction wrong");
            h.elapsed(1); require(h.word(music+3)==1 && h.c().data[music+5]==1,"max-delay loop wrong");
        }
    });
    h.test("all event masks consume their exact length and ignore read-ahead",[&]{
        for(unsigned mask=1;mask<256;++mask) {
            std::vector<uint8_t> bytes{15,0,uint8_t(mask)};
            for(unsigned ch=0;ch<4;++ch) if(mask&(1u<<ch)) bytes.push_back(uint8_t(60+ch));
            for(unsigned ch=0;ch<4;++ch) if(mask&(16u<<ch)) bytes.push_back(uint8_t(9+ch));
            bytes.push_back(1); // End is due two ticks after this update.
            auto terminal=unsigned(bytes.size());
            for(unsigned ch=0;ch<4;++ch) if(mask&(1u<<ch)) ++terminal;
            for(unsigned ch=0;ch<3;++ch) if(mask&(16u<<ch)) ++terminal;
            bytes.insert(bytes.end(),{0,1,0xff,96,96,96,96,255,255,255,255});
            h.c().data[event_buffer+18]=0xa5;
            h.play_midi(bytes);
            require(h.word(music+0)==uint16_t(terminal) && h.c().data[music+2]==2,
                "event read advanced by burst length instead of consumed bytes");
            require(h.word(music+3)==2,"buffered next delta is wrong");
            for(unsigned ch=0;ch<4;++ch) {
                require(h.note_index(ch)==(mask&(1u<<ch) ? 36+ch : 128),
                    "mask lost or invented a note update");
                require(h.c().data[notes+4*ch+2]==(mask&(16u<<ch) ? 9+ch : 24),
                    "mask lost or invented a control update");
            }
            h.elapsed(2);
            require(h.c().data[music+5]==0 && h.word(music+0)==terminal+2,
                "End consumed its prefetched trailing bytes");
            auto cursor=h.word(music+0);
            h.elapsed(255);
            require(h.word(music+0)==cursor && h.c().data[event_buffer+18]==0xa5,
                "event reader crossed its temporary buffer or resumed after End");
        }
    });
    h.test("24-bit cursor carry, End, and rewind",[&]{
        std::vector<uint8_t> bytes{1};
        constexpr unsigned count=32;
        for(unsigned i=0;i<count;++i) bytes.insert(bytes.end(),{0,1,uint8_t(36+i%60)});
        bytes.insert(bytes.end(),{0,0,1});
        h.command(14,1);
        h.play_midi(bytes,0x1fff0);
        auto start_cursor=h.word(music)|(uint32_t(h.c().data[music+2])<<16);
        require(start_cursor>=0x1fff0 && start_cursor<0x20000,"carry fixture started on the wrong side of the boundary");
        h.elapsed(count-1);
        auto final_cursor=h.word(music)|(uint32_t(h.c().data[music+2])<<16);
        require(h.note_index(0)==12+(count-1)%60 && final_cursor>=0x20000 && h.c().data[music+2]==2,
            "short carry stream cursor lost its high byte");
        h.elapsed(1);
        require(h.c().data[music+5]==1 && h.word(music+3)==1,"short carry stream terminal record failed");
        h.elapsed(1);
        require(h.note_index(0)==12 && (h.word(music)|(uint32_t(h.c().data[music+2])<<16))==start_cursor,
            "short carry stream did not rewind to its original pointer");
        h.command(14,0);
        h.play_midi({1,0,1,60,0,0,1});
        h.elapsed(1);
        require(h.c().data[music+5]==0 && h.amplitude(0)==255,"nonlooping stream terminal record failed");
    });
    h.test("pending saturation and Timer0 preservation",[&]{
        h.c().data[pending]=254; h.c().data[0xa05]=0;
        auto zero=h.c().data[2]; h.c().data[2]=0x5a;
        auto regs=h.c().data;
        uint64_t min=1000,max=0;
        for(int i=0;i<12;++i) { auto t=h.routine("timer0_compa_isr",true)+7; min=std::min(min,t); max=std::max(max,t); }
        require(h.c().data[pending]==255,"pending counter wrapped");
        for(unsigned i=0;i<32;++i) require(h.c().data[i]==regs[i],"Timer0 corrupted registers");
        std::cout<<"Timer0 total including entry/vector: "<<min<<".."<<max<<" cycles\n";
        h.c().data[2]=zero; // normal-context safe points restore ZERO first
        h.elapsed(255); require(h.c().data[pending]==0,"pending snapshot not cleared");
        for(unsigned i=0;i<4;++i) h.c().data[0xa05+i]=255;
        h.c().data[reg::addr::PINF]=0xf0;
        h.c().data[reg::addr::PINE]=64;
        h.c().data[reg::addr::PINB]=16;
        h.c().data[2]=0x5a;
        auto worst=h.routine("timer0_compa_isr",true)+7;
        std::cout<<"Timer0 with full millis carry and audio tick: "<<worst<<" cycles\n";
        require(worst==71,"Timer0 full-carry released-button path changed");
        h.c().data[2]=zero;
    });
    h.test("10/50/100 ms delayed servicing",[&]{
        for(unsigned ms : {10,50,100}) {
            h.command(14,1);
            h.play_midi({1,0,1,60,4,1,61,4,0,1});
            h.c().data[pending]=0; h.c().data[0xa05]=0;
            auto latch=h.word(controls);
            for(unsigned i=0;i<ms;++i) {
                h.routine("timer0_compa_isr",true);
                h.synth_sample();
                require(h.word(controls)==latch && h.word(music+3)==5,
                    "interrupts advanced the song instead of holding the current latch");
            }
            require(h.c().data[pending]==ms/4,"delayed pending time wrong");
            h.elapsed(ms/4);
            auto position=(1+ms/4)%11;
            require(h.word(music+3)==(position==0?1:position<6?6-position:11-position),"delayed catch-up countdown wrong");
            require(h.note_index(0)==36+(position==0 || position>=6),"delayed catch-up note wrong");
        }
    });
}
void synthesis(harness& h) {
    h.test("Timer1 wins simultaneous pending Timer0 interrupt arbitration", [&] {
        h.quiet();
        auto resume = h.c().pc;
        h.c().data[reg::addr::TIFR0] = 2;
        h.c().data[reg::addr::TIFR1] = 2;
        h.c().st(reg::addr::TIMSK0, 2);
        h.c().st(reg::addr::TIMSK1, 2);
        h.c().data[reg::addr::SREG] |= 128;
        h.c().prev_sreg |= 128;
        h.c().peripheral_queue.schedule(h.c().cycle_count, PQ_INTERRUPT);
        h.tick();
        require(h.c().pc == 0x22 && h.c().just_interrupted,
            "Timer1 COMPA did not win interrupt arbitration");
        require((h.c().data[reg::addr::TIFR0] & 2) && !(h.c().data[reg::addr::TIFR1] & 2),
            "arbitration consumed the wrong compare flag");
        h.until([&] { return h.c().active && h.c().pc == resume; });
        h.c().st(reg::addr::TIMSK0, 0);
        h.c().st(reg::addr::TIFR0, 2);
        h.quiet();
    });
    h.test("fixed early PWM write at both synthesis rates",[&]{
        auto dest=h.sym("primary_table");
        for(unsigned selected=0;selected<2;++selected) {
            h.command(13,selected);
            h.c().push(uint8_t(dest)); h.c().push(uint8_t(dest>>8));
            h.c().pc=uint16_t(h.sym("timer1_compa_isr"));
            h.c().data[reg::addr::SREG]&=0x7f; h.c().prev_sreg&=0x7f;
            auto start=h.c().cycle_count;
            h.until([&]{return h.c().pc==h.sym("timer1_endpoint_write");});
            require(h.c().cycle_count-start+7+2==18,"rate changed the early PWM write latency");
            h.until([&]{return h.c().pc==dest;});
        }
        std::cout<<"Timer1 PWM write including entry/vector: 18 cycles at both rates\n";
    });
    h.test("held output and restart",[&]{
        h.command(6); h.quiet();
        require(h.c().data[held_sample]==128,"enable did not prime neutral duty");
        auto regs=h.c().data; auto sp=h.c().sp();
        for(unsigned next=0;next<256;++next) {
            for(unsigned ch=0;ch<4;++ch) {
                h.word(controls+3*ch,0); h.control(ch,0);
            }
            // Bit 7 of a control stops its voice, so the lowest endpoint, -128, takes
            // one more step from a wholly low pulse.
            auto magnitude=unsigned(std::abs(int(next)-128)), noise_part=std::min(magnitude,127u);
            h.control(0,magnitude-noise_part); h.word(phases,0x8000);
            h.control(3,noise_part);
            h.word(noise,next<128 ? 0x4000 : 1);
            h.synth_sample();
            require(h.c().data[held_sample]==next,"sample construction wrong");
            for(unsigned r=0;r<32;++r)
                require(h.c().data[r]==regs[r],"synthesis ISR corrupted registers");
            require(h.c().sp()==sp,"synthesis ISR leaked native stack");
        }
        h.command(7); h.c().data[reg::addr::TC4H]=3; h.command(6); h.quiet();
        require(h.c().data[held_sample]==128,"disable/enable retained a stale sample");
        // The interrupt writes only the PWM low byte, so enabling output must clear the high byte.
        require(h.c().data[reg::addr::TC4H]==0,"enable left the Timer4 high byte set");
        h.synth_sample();
    });
    h.test("global gain command and SFX",[&]{
        h.command(14,1);
        h.play_midi({15,0,255,60,64,67,36,7,11,15,19,255,0,1});
        h.play_midi({4,0,0x44,69,31,255,0,1},0x21000,true);
        auto latch=h.c().data;
        auto musicwait=h.word(music+3), effectwait=h.word(sfx+3);
        for(unsigned value=0;value<256;++value) {
            for(unsigned ch=0;ch<3;++ch) h.word(phases+2*ch,0);
            h.word(noise,1); // positive post-update noise
            h.command(5,value);
            require(h.c().data[volume]==value && h.c().data[musicvolume]==255 && h.c().data[sfxvolume]==255,
                "global gain changed individual attenuation");
            int mix=0;
            for(unsigned ch=0;ch<4;++ch) {
                unsigned desired=ch==1 ? 31 : 7+4*ch;
                auto amp=desired;
                require(h.amplitude(ch)==amp,"master gain did not prepare owner amplitude");
                require(ch==3 ? h.word(noise)==1 : h.word(phases+2*ch)==0,"master gain reset oscillator");
                for(unsigned byte=0;byte<2;++byte)
                    require(h.c().data[controls+3*ch+byte]==latch[controls+3*ch+byte],
                        "master gain changed note increment");
                if(ch<3) {
                    require(h.c().data[duties+ch]==latch[duties+ch],"master gain changed waveform");
                    mix+=int(std::floor(127.*amp/128.+0.5));
                } else mix+=int(amp);
            }
            for(unsigned byte=0;byte<24;++byte)
                require(h.c().data[notes+byte]==latch[notes+byte],"master gain changed desired state");
            require(h.word(music+3)==musicwait && h.word(sfx+3)==effectwait,
                "master gain changed sequencing time");
            h.synth_sample();
            require(h.c().data[held_sample]==output(mix,value),
                "gain did not apply to combined music and SFX");
        }
        h.command(5,0); h.tone((69u<<16)|(128u<<8),31);
        h.synth_sample();
        require(h.amplitude(0)==31 && h.c().data[sfxnotes+2]==31 && h.c().data[held_sample]==128,
            "zero global gain failed to mute direct tone");
        h.command(5,32);
    });

    h.test("prepared amplitudes for every volume and both owners",[&]{
        unsigned cases=0;
        h.c().data[music+5]=1;
        for(bool effect : {false,true}) {
            h.c().data[sfx+6]=effect ? 10 : 0;
            for(unsigned master : {0u,1u,2u,31u,32u,64u,127u,128u,129u,192u,254u,255u}) {
                h.command(effect ? 12 : 11,master);
                for(unsigned volume=0;volume<32;++volume) {
                    auto count=effect ? 2u : 4u;
                    auto bank=effect ? sfxnotes : notes;
                    for(unsigned slot=0;slot<count;++slot) {
                        h.word(bank+4*slot,274);
                        h.c().data[bank+4*slot+2]=uint8_t(volume);
                        h.c().data[bank+4*slot+3]=uint8_t(32+slot*32);
                    }
                    h.routine("audio_commit");
                    ++cases;
                    for(unsigned channel=0;channel<4;++channel) {
                        if(effect && channel!=1 && channel!=3) continue;
                        auto prepared=(volume*master+127)/255;
                        // A tonal voice stops only at owner volume zero; noise whenever silent.
                        bool stopped=channel==3 ? !prepared : !master;
                        require(h.amplitude(channel)==(stopped ? 255 : prepared),"prepared owner attenuation wrong");
                        if(channel<3) require(h.c().data[duties+channel]==32+(effect ? 0 : channel)*32,
                            "prepared duty wrong");
                    }
                }
            }
        }
        std::cout<<"prepared amplitudes: "<<cases<<" ownership/master/volume cases passed\n";
    });
    h.test("pulse reciprocals are staged with the pitch and published with it",[&]{
        // Through the real foreground commit, so the division, the reuse of a staged byte that is
        // still the floor and the silent encoding all run.
        unsigned cases=0;
        for(unsigned selected=0;selected<2;++selected) {
            h.command(13,selected);
            h.c().data[music+5]=1;
            for(unsigned ch=0;ch<3;++ch)
            for(unsigned inc : {0u,1u,100u,255u,256u,257u,258u,300u,600u,1097u,2185u,3691u,4000u,8000u,16383u,32768u,65535u})
            for(unsigned previous : {0u,1097u,65535u,inc}) {
                std::fill_n(h.c().data.begin()+notes,24,0);
                h.word(notes+4*ch,uint16_t(previous)); h.c().data[notes+4*ch+2]=31; h.c().data[notes+4*ch+3]=64;
                h.routine("audio_commit");
                h.word(notes+4*ch,uint16_t(inc));
                auto regs=h.c().data; auto sp=h.c().sp();
                h.routine("audio_commit");
                for(unsigned voice=0;voice<3;++voice) {
                    // Each voice's published reciprocal follows its published (rate-scaled) increment.
                    auto expected=reciprocal(h.word(controls+3*voice));
                    require(h.c().data[recip+voice]==expected,"published reciprocal differs from 65536/increment");
                    auto staged=reciprocal(h.word(update_controls+3*voice));
                    require(h.c().data[update_recip+voice]==staged,"staged reciprocal differs from 65536/increment");
                    ++cases;
                }
                require(h.c().sp()==sp,"reciprocal staging leaked native stack");
                // The commit may clobber r18-r21 and r23-r25 like the rest of the staging, but not
                // the registers the division borrows.
                require(h.c().data[16]==regs[16] && h.c().data[17]==regs[17] && h.c().data[22]==regs[22],
                    "reciprocal division did not restore its borrowed registers");
            }
        }
        // Stepping the pitch keeps the staged byte whenever it is still the floor, and must replace
        // it exactly when it is not: every increment in order, then a vibrato-like random walk.
        h.command(13,0);
        unsigned kept=0, replaced=0;
        for(unsigned ch=0;ch<3;++ch) {
            std::fill_n(h.c().data.begin()+notes,24,0);
            h.c().data[notes+4*ch+2]=31; h.c().data[notes+4*ch+3]=64;
            unsigned inc=ch==0 ? 1 : 20000+3000*ch, state=12345+ch;
            for(unsigned step=0;step<(ch==0 ? 65538u : 4000u);++step) {
                if(ch==0) inc=step;
                else {
                    state=state*1103515245u+12345u;
                    int delta=int((state>>16)%61)-30;
                    inc=unsigned(std::clamp(int(inc)+delta,1,65535));
                }
                auto before=h.c().data[update_recip+ch];
                h.word(notes+4*ch,uint16_t(inc));
                h.routine("audio_commit");
                auto staged=h.c().data[update_recip+ch];
                require(staged==reciprocal(h.word(update_controls+3*ch)),"stepped reciprocal differs from 65536/increment");
                if(staged==before) ++kept; else ++replaced;
                ++cases;
            }
        }
        require(kept && replaced,"stepped pitches must both keep and replace the staged byte");
        std::cout<<"pulse reciprocals: "<<cases<<" staged and published values passed at both rates; stepping kept "
            <<kept<<" and replaced "<<replaced<<"\n";
    });
    auto sample=[](unsigned duty, unsigned position) { return position<duty ? 127 : -127; };
    h.test("every signed byte mix and shared-gain saturation",[&]{
        h.command(5,128);
        auto zero=h.c().data[2];
        h.c().data[2]=0x5a;
        h.c().data[1]=0xa5;
        h.c().data[reg::addr::SREG]=0xd5; h.c().prev_sreg=0xd5;
        auto regs=h.c().data; auto sp=h.c().sp();
        unsigned clippedlow=0, clippedhigh=0;
        std::array<std::array<unsigned,32>,2> amplitude_for{};
        for(unsigned negative=0;negative<2;++negative) for(unsigned amp=0;amp<=31;++amp) {
            int contribution=int(std::floor((negative ? -127. : 127.)*amp/128.+0.5));
            amplitude_for[negative][unsigned(std::abs(contribution))]=amp;
        }
        for(int mix=-124;mix<=124;++mix) {
            unsigned left=unsigned(std::abs(mix));
            for(unsigned ch=0;ch<4;++ch) {
                auto contribution=std::min(left,31u); left-=contribution;
                auto amp=ch==3 ? contribution : amplitude_for[mix<0][contribution];
                h.word(controls+3*ch,0); h.control(ch,amp);
                if(ch<3) h.word(phases+2*ch,mix<0 ? 0x8000 : 0);
            }
            require(left==0,"mix construction exceeded capacity");
            h.word(noise,mix<0 ? 0x4000 : 1);
            auto duty=output(mix,128);
            clippedlow+=mix < -32; clippedhigh+=mix > 31;
            auto t=h.synth_sample();
            h.isrmin=std::min(h.isrmin,t); h.isrmax=std::max(h.isrmax,t);
            require(h.c().data[held_sample]==duty,"saturation disagrees with signed reference");
            for(unsigned r=0;r<32;++r) require(h.c().data[r]==regs[r],"gain ISR corrupted registers");
            require(h.c().data[reg::addr::SREG]==0xd5,"gain ISR corrupted SREG");
            require(h.c().sp()==sp,"gain ISR leaked native stack");
        }
        require(clippedlow && clippedhigh,"gain test missed a saturation polarity");
        // Two loud positive tones must cancel against tone 2 and noise before clipping.
        for(unsigned ch=0;ch<4;++ch) {
            h.control(ch,31); if(ch<3) h.word(phases+2*ch,ch==2 ? 0x8000 : 0);
        }
        h.word(noise,0x4000);
        h.synth_sample();
        require(h.c().data[held_sample]==128,"mix clipped before contributions cancelled");
        h.c().data[2]=zero;
        std::cout<<"saturation reference: 249 signed byte mixes, "<<clippedlow
            <<" low and "<<clippedhigh<<" high saturations passed\n";
    });
    h.test("mixed pulse gains noise polarity and clipping",[&]{
        auto zero=h.c().data[2]; h.c().data[2]=0x5a;
        auto regs=h.c().data; auto sp=h.c().sp();
        for(unsigned amp=0;amp<=31; amp+=3) for(unsigned duty : {0u,1u,32u,64u,128u,192u,255u})
        for(unsigned pos=0;pos<256;pos+=17) for(unsigned path=0;path<3;++path) {
            int mix=0;
            for(unsigned ch=0;ch<3;++ch) {
                auto threshold=(duty+71*ch)%256, position=(pos+29*ch)%256, a=(amp+29*ch)%32;
                auto inc=uint16_t(1097+ch*997), target=uint16_t((position<<8)|255);
                h.word(controls+3*ch,inc); h.control(ch,a,threshold);
                h.word(phases+2*ch,uint16_t(target-inc));
                mix+=int(std::floor(pulse_sample(uint16_t(target-inc),inc,threshold,reciprocal(inc))*int(a)/128.+0.5));
            }
            auto noiseamp=(amp+87)%32;
            h.word(controls+9,path ? 1 : 0); h.control(3,noiseamp);
            auto seed=uint16_t(path==2 ? 0x6000 : path==1 ? 0x4000 : 1);
            h.word(noise,seed); seed=noise_next(seed);
            mix+=(seed&0x8000) ? -int(noiseamp) : int(noiseamp);
            h.synth_sample();
            require(h.c().data[held_sample]==std::clamp(128+mix,0,255),"mixed pulse/noise gain incorrect");
            require(h.word(noise)==seed,"noise LFSR path changed");
            for(unsigned r=0;r<32;++r) require(h.c().data[r]==regs[r],"mixed ISR corrupted registers");
            require(h.c().sp()==sp,"mixed ISR leaked stack");
        }
        h.c().data[2]=zero;
    });
    h.test("zero and narrow pulse duty at phase wrap",[&]{
        h.command(5,128);
        for(unsigned ch=0;ch<4;++ch) h.control(ch,255);
        h.word(controls,1097);
        h.control(0,31,0);
        h.word(phases,64694); // post-wrap phase 0x00ff
        h.synth_sample();
        require(h.c().data[held_sample]==4,"zero-duty pulse went high at phase wrap");
        h.control(0,31,1);
        h.word(phases,64950); // post-wrap phase 0x01ff
        h.synth_sample();
        require(h.c().data[held_sample]==60,"narrow pulse exceeded its duty at phase wrap");
    });
    h.test("pulse threshold boundaries and independent full-phase sweeps at both rates",[&]{
        require(!h.symbols.count("audio_waveforms"),"obsolete waveform table remains");
        unsigned cases=0;
        for(unsigned selected=0;selected<2;++selected) {
            h.command(13,selected);
            for(unsigned ch=0;ch<4;++ch) { h.word(controls+3*ch,0); h.control(ch,0); }
            for(unsigned ch=0;ch<3;++ch) {
                auto check=[&](unsigned duty,unsigned amp,unsigned inc,unsigned position) {
                    auto target=uint16_t((position<<8)|((position&1)?255:0));
                    h.word(phases+2*ch,uint16_t(target-inc));
                    h.word(controls+3*ch,inc); h.control(ch,amp,duty);
                    auto expected=std::clamp(128+int(std::floor(pulse_sample(uint16_t(target-inc),uint16_t(inc),duty,reciprocal(inc))*int(amp)/128.+0.5)),0,255);
                    h.synth_sample();
                    require(h.c().data[held_sample]==expected,"pulse comparison/scaling mismatch");
                    require(h.word(phases+2*ch)==target,"pulse phase addition mismatch");
                    ++cases;
                };
                for(unsigned duty : {0u,1u,2u,3u,32u,64u,128u,192u,224u,254u,255u})
                for(unsigned amp : {0u,1u,7u,15u,23u,31u})
                for(unsigned inc : {0u,1u,1097u,65535u})
                for(unsigned position : threshold_positions(duty)) check(duty,amp,inc,position);
                for(unsigned position=0;position<256;++position) check(128,31,1097,position);
                h.word(controls+3*ch,0); h.control(ch,0);
            }
        }
        std::cout<<"pulse reference: "<<cases<<" samples passed\n";
    });
    for(unsigned wave : {1u,2u}) h.test(wave==1 ? "triangle reference" : "sawtooth reference",[&]{
        unsigned cases=0;
        for(unsigned selected=0;selected<2;++selected) {
            h.command(13,selected);
            for(unsigned ch=0;ch<4;++ch) { h.word(controls+3*ch,0); h.control(ch,0); }
            for(unsigned ch=0;ch<3;++ch) {
                auto check=[&](unsigned amp,unsigned inc,unsigned position) {
                    auto target=uint16_t((position<<8)|((position&1)?255:0));
                    h.word(phases+2*ch,uint16_t(target-inc));
                    h.word(controls+3*ch,inc); h.control(ch,amp,(position*71)%256,wave);
                    int value=wave==1 ? int(2*std::min(position,255-position))-127 : int(position)-128;
                    int contribution=int(std::floor(value*int(amp)/128.+0.5));
                    auto regs=h.c().data; auto sp=h.c().sp();
                    h.synth_sample();
                    require(h.c().data[held_sample]==std::clamp(128+contribution,0,255),"non-pulse scaling mismatch");
                    require(h.word(phases+2*ch)==target,"non-pulse phase addition mismatch");
                    for(unsigned r=0;r<32;++r) require(h.c().data[r]==regs[r],"triangle ISR corrupted registers");
                    require(h.c().sp()==sp && h.c().data[reg::addr::SREG]==regs[reg::addr::SREG],
                        "triangle ISR corrupted stack or SREG");
                    ++cases;
                };
                for(unsigned amp : {0u,1u,7u,15u,23u,31u})
                for(unsigned inc : {0u,1u,1097u,65535u})
                for(unsigned position : {0u,1u,63u,64u,65u,127u,128u,129u,191u,192u,254u,255u})
                    check(amp,inc,position);
                for(unsigned position=0;position<256;++position) check(31,1097,position);
                h.control(ch,0);
            }
        }
        std::cout<<(wave==1 ? "triangle" : "sawtooth")<<" reference: "<<cases<<" samples passed\n";
    });
    h.test("all 27 tonal waveform mixtures with noise and clipping",[&]{
        unsigned cases=0;
        for(unsigned waves=0;waves<27;++waves) for(unsigned amp : {0u,1u,7u,15u,31u})
        for(unsigned pos : {0u,1u,31u,63u,64u,95u,127u,128u,129u,191u,192u,223u,254u,255u}) for(unsigned path=0;path<3;++path) {
            int mix=0; auto selection=waves;
            for(unsigned ch=0;ch<3;++ch) {
                auto p=(pos+71*ch)%256, duty=(29+53*ch)%256;
                auto wave=selection%3; selection/=3;
                auto before=uint16_t((p<<8)-1097);
                int value=wave==2 ? int(p)-128 : wave==1 ? int(2*std::min(p,255-p))-127 : pulse_sample(before,1097,duty,reciprocal(1097));
                h.control(ch,amp,duty,wave);
                h.word(controls+3*ch,1097); h.word(phases+2*ch,before);
                mix+=int(std::floor(value*int(amp)/128.+0.5));
            }
            auto seed=uint16_t(path==2 ? 0x6000 : path==1 ? 0x4000 : 1);
            h.control(3,amp); h.word(controls+9,path ? 1 : 0);
            h.word(noise,seed); seed=noise_next(seed);
            mix+=(seed&0x8000) ? -int(amp) : int(amp);
            h.synth_sample();
            require(h.c().data[held_sample]==std::clamp(128+mix,0,255),"mixed waveform/noise sample mismatch");
            require(h.word(noise)==seed,"tonal waveform altered noise behavior");
            ++cases;
        }
        std::cout<<"waveform mixtures: "<<cases<<" combinations passed\n";
    });
    h.test("tonal instruction cycle counts are phase independent",[&]{
        unsigned cases=0;
        for(unsigned ch=0;ch<3;++ch) for(unsigned wave=0;wave<3;++wave) {
            auto begin="audio_wave_begin"+std::to_string(ch), end="audio_wave_end"+std::to_string(ch);
            // Exercise every reachable volume plus the stopped sentinel.
            auto check=[&](unsigned amp,unsigned position) {
                ++cases;
                h.control(ch,amp,128,wave); h.word(controls+3*ch,0); h.word(phases+2*ch,uint16_t(position<<8));
                h.word(26,0x1234);
                h.c().pc=uint16_t(h.sym(begin.c_str()));
                auto cycles=h.until([&]{return h.c().pc==h.sym(end.c_str());});
                // With a zero increment a pulse is wholly high below the threshold, wholly low
                // past it (quickly, unless the high bytes tie), and the tie compares both bytes.
                require(cycles==(amp==255 ? 5 : wave==2 ? 31 : wave==1 ? 35 :
                    position<128 ? 28 : position==128 ? 43 : 31),"tonal synthesis cycle target changed");
                int value=wave==2 ? int(position)-128 : wave==1 ? int(2*std::min(position,255-position))-127 : (position<128 ? 127 : -127);
                auto contribution=amp==255 ? 0 : int(std::floor(value*int(amp)/128.+0.5));
                require(h.c().data[26]==uint8_t(0x34+contribution) && h.c().data[27]==0x12,"byte multiply/rounding/accumulation mismatch");
            };
            for(unsigned index=0;index<=32;++index)
                for(unsigned position : {0u,1u,63u,64u,127u,128u,129u,191u,192u,254u,255u})
                    check(index==32 ? 255 : index,position);
            for(unsigned amp : {0u,1u,15u,31u,255u})
                for(unsigned position=0;position<256;++position) check(amp,position);
        }
        std::cout<<"tonal synthesis: "<<cases<<" directed/full-phase cases; triangle 35, sawtooth 31 cycles on all channels and phases\n";
        std::cout<<"stopped tonal synthesis: 5 cycles on all channels and waveforms\n";
    });
    h.test("pulse paths: cycle counts and values for every kind of sample",[&]{
        // The timings include the 20 cycles shared by all pulse paths.
        unsigned cases=0, paths[6]{};
        for(unsigned ch=0;ch<3;++ch) {
            auto begin="audio_wave_begin"+std::to_string(ch), end="audio_wave_end"+std::to_string(ch);
            for(unsigned selected=0;selected<2;++selected) {
                h.command(13,selected);
                for(unsigned duty : {0u,1u,32u,64u,96u,128u,192u,254u,255u})
                for(unsigned inc : {1u,256u,257u,600u,1097u,2185u,3691u,8000u,8191u}) {
                    unsigned threshold=duty<<8;
                    std::vector<unsigned> positions{0,1,0xffff,0x8000,threshold,threshold+1,threshold-1,
                        65536-inc,65537-inc,65535-inc,threshold-inc,threshold-inc+1,threshold-inc-1,
                        threshold+inc,threshold+inc-1,threshold+inc+1,threshold+256,threshold+inc+256};
                    for(unsigned position=0;position<65536;position+=997) positions.push_back(position);
                    for(auto raw : positions) {
                        auto before=uint16_t(raw);
                        for(unsigned amp : {1u,31u}) {
                            h.control(ch,amp,duty,0); h.word(controls+3*ch,uint16_t(inc)); h.word(phases+2*ch,before);
                            h.sync_recips(); h.word(26,0x1234);
                            h.c().pc=uint16_t(h.sym(begin.c_str()));
                            unsigned top=h.c().sp(), deepest=top;
                            auto cycles=h.until([&]{deepest=std::min(deepest,unsigned(h.c().sp()));return h.c().pc==h.sym(end.c_str());});
                            unsigned phase=unsigned(before)+inc, high=(phase>>8)&255, kind;
                            if(phase>0xffff) kind=high<duty ? 3 : 4;
                            else if(high<duty) kind=0;
                            else if(inc>>8 < high-duty) kind=1;
                            else {
                                auto past=((high-duty)<<8)|(phase&255);
                                kind=past>=inc ? 2 : 5;
                            }
                            static constexpr unsigned expected_cycles[6]{28,31,43,54,45,68};
                            require(cycles==expected_cycles[kind],"pulse path cycle count changed");
                            require(top==h.c().sp() && top==deepest,"pulse path must not touch the stack");
                            ++paths[kind];
                            auto value=pulse_sample(before,uint16_t(inc),duty,reciprocal(inc));
                            auto contribution=int(std::floor(value*int(amp)/128.+0.5));
                            require(h.c().data[26]==uint8_t(0x34+contribution) && h.c().data[27]==0x12,
                                "pulse value, rounding or accumulation mismatch");
                            require(h.word(phases+2*ch)==uint16_t(phase),"pulse phase addition mismatch");
                            ++cases;
                        }
                    }
                }
                h.control(ch,0); h.word(controls+3*ch,0);
            }
        }
        for(unsigned count : paths) require(count,"a pulse path was never exercised");
        std::cout<<"pulse paths: "<<cases<<" samples; high "<<paths[0]<<", low "<<paths[1]+paths[2]
            <<", rising "<<paths[3]<<", clamped rising "<<paths[4]<<", falling "<<paths[5]
            <<"; 28 high, 31 low, 54 rising, 45 clamped rising, 68 falling cycles\n";
    });
    h.test("noise states, amplitudes, gates and exact instruction timing",[&]{
        unsigned cases=0;
        std::vector<uint16_t> states{0,1,0x8000,0x2000,0x4000,0x6000,0xffff,0xaaaa,0x5555};
        for(unsigned seed=1;seed<=63;++seed) states.push_back(seed_state(seed));
        bool feedback[4]{}, polarity[2]{};
        for(unsigned selected=0;selected<2;++selected) {
            h.command(13,selected);
            for(unsigned index=0;index<=32;++index) for(auto state : states) {
                unsigned amp=index==32 ? 255u : index;
                h.control(3,amp); h.word(controls+9,amp==255 ? 0 : 1);
                h.word(noise,state); h.word(26,0x1234); h.c().data[noise_spare]=0xa5;
                h.c().pc=uint16_t(h.sym("audio_noise_begin"));
                auto cycles=h.until([&]{return h.c().pc==h.sym("audio_noise_end");});
                auto next=amp==255 ? state : noise_next(state);
                auto contribution=amp==255 ? 0 : (next&0x8000) ? -int(amp) : int(amp);
                require(h.c().data[26]==uint8_t(0x34+contribution) && h.c().data[27]==0x12,"noise byte accumulation changed");
                require(h.word(noise)==next,"recurrence or stopped gate changed");
                require(h.c().data[noise_spare]==0xa5,"reserved old noise byte used by synthesis");
                require(cycles==(amp==255 ? 5u : 20u),"noise synthesis cycle target changed");
                feedback[(uint16_t(state<<1)>>14)&3]=true;
                polarity[(next>>15)&1]=true;
                ++cases;
            }
        }
        for(bool seen : feedback) require(seen,"missing shifted feedback combination");
        for(bool seen : polarity) require(seen,"missing noise polarity");
        std::cout<<"noise synthesis: "<<cases<<" cases; 20 active, 5 stopped cycles at both rates\n";
    });
    h.test("all AVMS seed publications and fixed regression vectors",[&]{
        constexpr uint16_t expected[]{0xa44b,0x4897,0x912f,0x225e,0x44bd,0x897b,0x12f6,0x25ec};
        constexpr unsigned negative[]{1,0,1,0,0,1,0,0};
        for(unsigned selected=0;selected<2;++selected) {
            h.command(13,selected);
            for(unsigned seed=1;seed<=63;++seed) {
                std::array<uint16_t,32> sequence;
                for(unsigned repeat=0;repeat<2;++repeat) {
                    h.play({8,0,0x88,0,0,0x9f,uint8_t(seed),0,8,0x34,0x12,255,0,1});
                    require(h.word(noise)==seed_state(seed),"16-bit stopped seed mapping failed");
                    h.synth_sample();
                    require(h.word(noise)==seed_state(seed) && h.amplitude(3)==255,"stopped seed advanced");
                    h.elapsed(1);
                    require(h.word(noise)==seed_state(seed) && h.amplitude(3)==31,"pitch-only activation reseeded");
                    auto state=seed_state(seed);
                    for(unsigned n=0;n<sequence.size();++n) {
                        state=noise_next(state); h.synth_sample();
                        require(h.word(noise)==state,"seed sample recurrence failed");
                        if(repeat) require(sequence[n]==state,"repeated seed sequence differs");
                        else sequence[n]=state;
                    }
                }
            }
            h.word(noise,seed_state(37)); h.control(3,31);
            for(unsigned n=0;n<8;++n) {
                h.synth_sample();
                require(h.word(noise)==expected[n],"seed 37 fixed state vector failed");
                require((h.word(noise)>>15)==negative[n],"seed 37 polarity vector failed");
            }
        }
    });
    h.test("sample reference and register preservation",[&]{
        std::array<uint16_t,3> phase{{65520,0x7fff,1234}};
        std::array<uint16_t,4> inc{{100,3691,257,8000}};
        std::array<uint8_t,4> amp{{31,31,31,31}};
        uint16_t lfsr=1;
        for(int i=0;i<4;++i) { if(i<3) h.word(phases+2*i,phase[i]); h.word(controls+3*i,inc[i]); h.control(i,amp[i]); }
        h.word(noise,lfsr);
        auto zero=h.c().data[2];
        h.c().data[2]=0x5a; // direct floating-point paths borrow r2
        h.c().data[1]=0xa5; // FMULSU must preserve the interrupted r1 value too
        auto regs=h.c().data; auto sp=h.c().sp();
        for(unsigned n=0;n<1024;++n) {
            int duty=128;
            for(int i=0;i<4;++i) {
                if(i==3) { lfsr=noise_next(lfsr); duty+=(lfsr&0x8000)?-amp[i]:amp[i]; }
                else {
                    auto value=pulse_sample(phase[i],inc[i],128,reciprocal(inc[i]));
                    phase[i]=uint16_t(phase[i]+inc[i]); duty+=int(std::floor(value*int(amp[i])/128.+0.5));
                }
            }
            auto t=h.synth_sample();
            h.isrmin=std::min(h.isrmin,t); h.isrmax=std::max(h.isrmax,t);
            require(duty>=4 && duty<=252,"mix overflow");
            require(h.c().data[held_sample]==duty,"assembly sample disagrees with reference");
            require(h.word(noise)==lfsr,"LFSR mismatch");
            for(unsigned i=0;i<32;++i) require(h.c().data[i]==regs[i],"synth ISR corrupted registers");
            require(h.c().sp()==sp,"synth ISR stack leak");
        }
        for(int i=0;i<3;++i) require(h.word(phases+2*i)==phase[i],"phase wrap mismatch");
        for(int i=0;i<4;++i) h.c().data[controls+3*i+2]=0;
        h.synth_sample(); require(h.c().data[held_sample]==128,"silence wrong");
        h.c().data[2]=zero;
    });
    h.test("note tuning",[&]{
        double maxcents=0;
        for(int note=24;note<=95;++note) {
            h.play_midi({1,0,1,uint8_t(note),9,0,1});
            auto expected=440*std::pow(2.,(note-69)/12.);
            auto rounded=uint16_t(2*h.increment(note));
            require(h.word(controls)==rounded,"canonical pitch rounding wrong");
            auto cents=std::abs(1200*std::log2(rounded*7812.5/65536/expected));
            // The universal 5 cent flat shift plus at most six cents of per-note correction,
            // plus increment rounding.
            require(cents<12,"note tuning drifted more than the tuning table allows");
            maxcents=std::max(maxcents,cents);
            // Notes below F3 carry only the universal shift.
            if(note<53) {
                auto shifted=uint16_t(std::lround(expected*std::pow(2.,-5/1200.)*65536/15625));
                require(h.increment(note)==shifted,"low note should carry only the universal tuning shift");
            }
        }
        std::cout<<"maximum tuning error: "<<maxcents<<" cents\n";
    });
}
void shared_gain(harness& h) {
    h.test("independent byte-sum and shared-gain boundaries",[&]{
        auto zero=h.c().data[2]; h.c().data[2]=0x5a;
        bool seen[249][256]{};
        unsigned cases=0;
        auto check=[&](int mix,unsigned master) {
            if(seen[mix+124][master]) return;
            seen[mix+124][master]=true; ++cases;
            unsigned remaining=unsigned(std::abs(mix));
            for(unsigned ch=0;ch<4;++ch) {
                unsigned amp=std::min(remaining,31u); remaining-=amp;
                h.control(ch,amp); h.word(controls+3*ch,0);
                if(ch<3) h.word(phases+2*ch,mix<0 ? 0x8000 : 0);
            }
            h.word(noise,mix<0 ? 0x4000 : 1);
            h.c().data[volume]=uint8_t(master);
            auto regs=h.c().data; auto sp=h.c().sp();
            h.synth_sample();
            require(h.c().data[held_sample]==output(mix,master),"shared output gain/rounding/saturation mismatch");
            for(unsigned r=0;r<32;++r) require(h.c().data[r]==regs[r],"output gain corrupted registers");
            require(h.c().sp()==sp,"output gain leaked stack");
        };
        // Every mix at these gains includes all adjacent rounding/saturation
        // transitions in the legal mix interval for the selected coefficients.
        for(int mix=-124;mix<=124;++mix)
            for(unsigned master : {0u,1u,2u,15u,16u,31u,32u,33u,63u,64u,65u,
                127u,128u,129u,191u,192u,254u,255u}) check(mix,master);
        for(unsigned master=0;master<256;++master)
            for(int mix : {-124,-123,-64,-33,-32,-31,-17,-16,-1,0,1,16,17,31,32,33,64,123,124})
                check(mix,master);
        h.c().data[2]=zero;
        std::cout<<"shared output gain: "<<cases<<" unique sum/gain pairs passed\n";
    });
}

void mixer_profile(harness& h) {
    for(unsigned selected=0;selected<2;++selected) for(unsigned master : {0u,1u,32u,128u,255u}) {
        h.command(13,selected); h.command(5,master);
        uint64_t ordinary_min=10000, ordinary_max=0, pending_max=0;
        for(unsigned waves=0;waves<27;++waves) for(unsigned signs=0;signs<16;++signs)
        for(unsigned phase_byte : {0u,65u})
        for(unsigned packet : {0u,128u,129u,130u,164u,165u,191u}) {
            unsigned selection=waves;
            for(unsigned ch=0;ch<4;++ch) {
                h.word(controls+3*ch,1);
                if(ch<3) h.word(phases+2*ch,uint16_t(((phase_byte+(signs&(1u<<ch) ? 128 : 0))&255)<<8));
                h.control(ch,31,128,selection%3); selection/=3;
            }
            h.word(noise,signs&8 ? 0x4000 : 1);
            std::copy_n(h.c().data.begin()+controls,packet_bytes,h.c().data.begin()+update_controls);
            h.c().data[update]=uint8_t(packet);
            auto cycles=h.synth_sample();
            require(cycles<1024,"mixer ISR missed shortest supported deadline");
            if(packet) pending_max=std::max(pending_max,cycles);
            else { ordinary_min=std::min(ordinary_min,cycles); ordinary_max=std::max(ordinary_max,cycles); }
        }
        uint64_t stopped_min=10000, stopped_max=0, stopped_pending=0;
        for(unsigned packet : {0u,128u,129u,165u,191u}) {
            for(unsigned ch=0;ch<4;++ch) { h.word(controls+3*ch,0); h.control(ch,255); }
            std::copy_n(h.c().data.begin()+controls,packet_bytes,h.c().data.begin()+update_controls);
            h.c().data[update]=uint8_t(packet);
            auto state=h.word(noise);
            auto cycles=h.synth_sample();
            require(cycles<1024,"stopped mixer ISR missed shortest supported deadline");
            require(h.word(noise)==(packet&63 ? seed_state(packet&63) : state),"stopped mixer advanced noise");
            if(packet) stopped_pending=std::max(stopped_pending,cycles);
            else { stopped_min=std::min(stopped_min,cycles); stopped_max=std::max(stopped_max,cycles); }
        }
        std::cout<<"mixer profile rate="<<selected<<" master="<<master
            <<" ordinary="<<ordinary_min<<".."<<ordinary_max<<" pending="<<pending_max
            <<" stopped="<<stopped_min<<".."<<stopped_max<<" stopped_pending="<<stopped_pending<<"\n";
    }
}

// Worst case: every voice on an edge of every waveform, with pending controls and reseeds.
void isr_bounds(harness& h) {
    h.test("interrupt bounds including pending controls and reseeds",[&]{
        for(unsigned selected=0;selected<2;++selected) {
            h.command(13,selected);
            uint64_t maximum=0;
            for(unsigned waves=0;waves<27;++waves) for(unsigned packet : {0u,128u,129u,130u}) {
                unsigned bits=waves;
                for(unsigned ch=0;ch<4;++ch) {
                    h.word(controls+3*ch,65535); if(ch<3) h.word(phases+2*ch,65535);
                    h.control(ch,31,128,bits%3); bits/=3;
                }
                std::copy_n(h.c().data.begin()+controls,packet_bytes,h.c().data.begin()+update_controls);
                h.c().data[update]=uint8_t(packet); h.word(noise,1);
                maximum=std::max(maximum,h.synth_sample());
            }
            require(maximum<(selected ? 1024u : 2048u),"ISR missed synthesis deadline");
            std::cout<<"rate "<<selected<<": worst pending ISR "<<maximum<<" cycles\n";
        }
    });
}

void sentinels(harness& h) {
    h.test("stopped foreground voices freeze and reactivate sample exactly",[&]{
        for(unsigned selected=0;selected<2;++selected) for(unsigned ch=0;ch<4;++ch)
        for(unsigned wave=0;wave<(ch==3 ? 1u : 3u);++wave) {
            h.command(7); h.command(13,selected); h.command(5,255);
            std::fill_n(h.c().data.begin()+notes,24,0);
            h.c().data[music+5]=1;
            h.c().data[notes+4*ch+2]=uint8_t(31|(wave ? 32 : 0)|(wave==2 ? 64 : 0));
            h.c().data[notes+4*ch+3]=71;
            h.routine("audio_commit"); // zero desired increment with nonzero volume
            std::array<uint16_t,4> expected;
            for(unsigned voice=0;voice<4;++voice) {
                require(h.amplitude(voice)==255 && h.word(controls+3*voice)==0,
                    "zero increment was not encoded as a stopped sentinel");
                expected[voice]=uint16_t(0xf123+997*voice);
                if(voice<3) h.word(phases+2*voice,expected[voice]);
            }
            h.word(noise,seed_state(37));
            expected[3]=seed_state(37);
            for(unsigned n=0;n<128;++n) {
                require(h.synth_sample()==79 && h.c().data[held_sample]==128,"stopped voice contributed to mix");
                for(unsigned voice=0;voice<3;++voice)
                    require(h.word(phases+2*voice)==expected[voice],"stopped phase changed");
                require(h.word(noise)==seed_state(37),"stopped LFSR changed");
            }
            h.word(notes+4*ch,0x713b); h.routine("audio_commit");
            require(h.amplitude(ch)==31,"reactivation did not replace sentinel with normal gain");
            uint16_t lfsr=seed_state(37);
            for(unsigned n=0;n<128;++n) {
                uint16_t before=0, inc=0;
                if(ch<3) { before=expected[ch]; inc=h.word(controls+3*ch); expected[ch]=uint16_t(before+inc); }
                int contribution;
                if(ch==3) {
                    lfsr=noise_next(lfsr); expected[3]=lfsr;
                    contribution=(lfsr&0x8000) ? -31 : 31;
                } else {
                    unsigned p=expected[ch]>>8;
                    int sample=wave==2 ? int(p)-128 : wave==1 ? int(2*std::min(p,255-p))-127 : pulse_sample(before,inc,71,reciprocal(inc));
                    contribution=int(std::floor(sample*31/128.+0.5));
                }
                h.synth_sample();
                require((ch==3 || h.word(phases+2*ch)==expected[ch]) && h.word(noise)==lfsr,
                    "reactivation lost phase or LFSR continuity");
                require(h.c().data[held_sample]==output(contribution,255),"reactivation sample mismatch");
            }
        }
    });
    h.test("silent tonal voices keep running unless their owner volume is zero, and silent noise stops",[&]{
        enum { CHANNEL_VOLUME, OWNER_VOLUME, MASTER_VOLUME };
        for(unsigned selected=0;selected<2;++selected) for(unsigned ch=0;ch<4;++ch)
        for(unsigned wave=0;wave<(ch==3 ? 1u : 3u);++wave)
        for(unsigned muted : {CHANNEL_VOLUME,OWNER_VOLUME,MASTER_VOLUME}) {
            h.command(7); h.command(13,selected);
            h.command(5,muted==MASTER_VOLUME ? 0 : 255);
            h.command(11,muted==OWNER_VOLUME ? 0 : 255);
            std::fill_n(h.c().data.begin()+notes,24,0);
            h.c().data[music+5]=1;
            auto flags=unsigned((wave ? 32 : 0)|(wave==2 ? 64 : 0));
            h.word(notes+4*ch,0x713b);
            h.c().data[notes+4*ch+2]=uint8_t(flags|(muted==CHANNEL_VOLUME ? 0 : 31));
            h.c().data[notes+4*ch+3]=71;
            h.routine("audio_commit");
            // Only a tonal voice has a phase to keep in relation to the others.
            bool runs=muted==MASTER_VOLUME || (muted==CHANNEL_VOLUME && ch<3);
            unsigned prepared=muted==MASTER_VOLUME ? 31 : 0;
            require(h.amplitude(ch)==(runs ? prepared : 255) && h.word(controls+3*ch)!=0,
                "muted voice stopped or kept running wrongly");
            uint16_t phase=0xf123; uint16_t lfsr=seed_state(37);
            if(ch<3) h.word(phases+2*ch,phase); h.word(noise,lfsr);
            for(unsigned n=0;n<512;++n) {
                if(n==256) {
                    h.c().data[notes+4*ch+2]=uint8_t(flags|31);
                    h.command(5,255); // envelope/volume restoration must not reset phase
                    h.command(11,255);
                    h.routine("audio_commit"); // publish the manually edited channel volume
                    require(h.amplitude(ch)==31,"unmute lost prepared gain");
                }
                bool running=runs || n>=256;
                uint16_t before=phase, inc=ch<3 ? h.word(controls+3*ch) : 0;
                if(running) {
                    if(ch<3) phase=uint16_t(phase+inc);
                    else lfsr=noise_next(lfsr);
                }
                int amplitude=n>=256 ? 31 : int(prepared), contribution=0;
                if(running && ch==3) contribution=(lfsr&0x8000) ? -amplitude : amplitude;
                else if(running) {
                    unsigned p=phase>>8;
                    int sample=wave==2 ? int(p)-128 : wave==1 ? int(2*std::min(p,255-p))-127 : pulse_sample(before,inc,71,reciprocal(inc));
                    contribution=int(std::floor(sample*amplitude/128.+0.5));
                }
                h.synth_sample();
                require((ch==3 || h.word(phases+2*ch)==phase) && h.word(noise)==lfsr,"mute/unmute changed oscillator continuity");
                require(h.c().data[held_sample]==output(contribution,n<256 && muted==MASTER_VOLUME ? 0 : 255),
                    "mute/unmute sample mismatch");
            }
        }
    });
    h.test("enabling output stops idle voices before any play",[&]{
        h.command(7);
        std::fill_n(h.c().data.begin()+controls,12,0); // the state a cold start leaves
        h.command(6); h.quiet();
        for(unsigned ch=0;ch<4;++ch) require(h.amplitude(ch)==255,"enable left an idle voice running");
        require(h.synth_sample()==77 && h.c().data[held_sample]==128,"idle output is not silent");
    });
    h.test("pending explicit noise retrigger is accepted while stopped",[&]{
        for(unsigned selected=0;selected<2;++selected) {
            h.play({8,0,0x88,0,0,0x9f,37,0,0x80,0x9f,11,255,0,1});
            h.command(13,selected);
            require(h.amplitude(3)==255 && h.word(controls+9)==0,"zero-pitch retrigger became active");
            h.word(noise,0xf123);
            h.c().st(reg::addr::TIMSK1,2);
            h.c().data[pending]=1; h.routine("audio_service_func");
            require(h.c().data[update]==(128|11) && h.word(noise)==0xf123,
                "stopped retrigger modified live state before publication");
            require(h.c().data[update_controls+11]==255,"stopped retrigger lost sentinel");
            h.synth_sample();
            require(!h.c().data[update] && h.amplitude(3)==255 && h.word(noise)==seed_state(11),
                "stopped sentinel suppressed pending reseed");
            for(unsigned n=0;n<128;++n) h.synth_sample();
            require(h.word(noise)==seed_state(11),"stopped retrigger advanced afterward");
            h.quiet();
        }
    });
}
void rates(harness& h) {
    h.test("rate scaling, overflow, state preservation, and disabled output",[&]{
        h.command(14,1);
        h.play_midi({15,0,255,60,64,67,36,7,8,9,10,255,0,1});
        h.play_midi({12,0,0xcc,80,69,0x6c,13,255,0,1},0x21000,true);
        h.command(11,64); h.command(12,96);
        for(unsigned ch=0;ch<4;++ch) h.word(ch==3 ? noise : phases+2*ch,uint16_t(0xf321+ch));
        auto desired=h.c().data;
        for(unsigned selected : {1u,0u,1u,0u}) {
            h.command(13,selected);
            require(h.c().data[rate]==selected && h.c().timer1.ocrNa==(selected ? 127 : 255),
                "rate command did not select matching timer TOP");
            require(h.c().data[reg::addr::TIMSK1]==0 && h.c().data[reg::addr::TCCR1B]==0,
                "selecting a rate enabled stopped output");
            for(unsigned ch=0;ch<4;++ch) {
                auto source=(ch==1 || ch==3) ? sfxnotes+4*(ch==3) : notes+4*ch;
                require(h.word(controls+3*ch)==h.word(source)*(selected ? 1 : 2),
                    "rate scaling used the wrong owner or accumulated rounding");
                require(h.word(ch==3 ? noise : phases+2*ch)==0xf321+ch,"rate switch reset oscillator phase");
                auto amp=h.c().data[source+2]&31;
                auto gain=ch==1 || ch==3 ? 96 : 64;
                require(h.amplitude(ch)==(amp*gain+127)/255,
                    "rate switch changed owner gain");
            }
            require(std::equal(desired.begin()+notes,desired.begin()+update_controls,h.c().data.begin()+notes),
                "rate switch changed desired pitches, ownership, cursor, wait, or status");
            require(h.c().data[noise]==desired[noise] && h.c().data[noise+1]==desired[noise+1] && h.c().data[held_sample]==desired[held_sample],
                "rate switch changed noise seed or held output");
            h.command(13,selected);
            for(unsigned invalid : {2u,3u,127u,255u}) h.command(13,invalid);
            require(h.c().data[rate]==selected,"invalid rate changed the selection");
        }
        h.command(8);
        for(unsigned pitch : {0u,1u,16383u,16384u,32767u,32768u,32769u,65535u}) {
            h.word(notes,uint16_t(pitch));
            for(unsigned selected : {1u,0u}) {
                h.command(13,selected);
                require(h.word(notes)==pitch && h.word(controls)==(selected ? pitch : std::min(pitch*2,65535u)),
                    "raw pitch scaling wrapped, muted, or modified canonical state");
            }
        }
        h.command(13,1); h.command(3); h.command(2); h.command(7); h.command(6); h.quiet();
        require(h.c().data[rate]==1 && h.c().timer1.ocrNa==127,
            "pause/stop/disable/enable lost the selected rate");
    });
    h.test("live rate switch drains pending controls and publishes atomically",[&]{
        h.command(14,1);
        h.play_midi({15,0,255,60,64,67,36,7,8,9,10,255,0,1});
        for(unsigned selected : {1u,0u}) {
            h.c().st(reg::addr::TIMSK1,2);
            h.routine("audio_commit");
            require(h.c().data[update]==0x80,"rate fixture lacks an outstanding packet");
            h.c().st(reg::addr::TCNT1H,0); h.c().st(reg::addr::TCNT1L,0);
            h.c().st(reg::addr::TIFR1,2); h.c().st(reg::addr::TCCR1B,10);
            auto old_top=h.c().timer1.ocrNa;
            h.word(16,uint16_t(selected)); h.word(22,13);
            auto regs=h.c().data; auto sp=h.c().sp();
            h.c().pc=uint16_t(h.sym("sys_audio_impl"));
            unsigned samples=0;
            bool changed=false;
            h.tick();
            while(!h.boundary()) {
                if(h.c().timer1.ocrNa!=old_top) changed=true;
                if(h.c().pc==h.sym("timer1_compa_isr")) {
                    ++samples;
                    for(unsigned ch=0;ch<4;++ch)
                        require(h.word(controls+3*ch)==h.word(notes+4*ch)*
                            ((changed ? selected : 1-selected) ? 1 : 2),
                            "ISR saw controls scaled for a different timer rate");
                }
                h.tick();
            }
            require(samples && changed && h.c().data[update]==0,
                "rate switch lost a pending packet or failed to restart output");
            for(unsigned r=2;r<24;++r) require(h.c().data[r]==regs[r],"rate SYS corrupted guest registers");
            require(h.c().sp()==sp,"rate SYS leaked native stack");
            h.quiet();
        }
    });
}
void handoff(harness& h) {
    h.test("every stopped mask publishes both transition directions atomically",[&]{
        for(unsigned stopped=0;stopped<16;++stopped) {
            h.quiet();
            h.c().data[music+5]=1;
            auto desired=[&](unsigned mask) {
                for(unsigned ch=0;ch<4;++ch) {
                    h.word(notes+4*ch,mask&(1u<<ch) ? 0 : 0x371b);
                    h.c().data[notes+4*ch+2]=uint8_t(31|(ch<3 ? 96 : 0));
                    h.c().data[notes+4*ch+3]=uint8_t(32+ch*29);
                }
            };
            desired(stopped); h.routine("audio_commit");
            std::array<uint8_t,packet_bytes> previous;
            std::copy_n(h.c().data.begin()+controls,packet_bytes,previous.begin());
            desired(stopped^15);
            h.c().st(reg::addr::TIMSK1,2);
            auto dest=h.sym("primary_table");
            h.c().push(uint8_t(dest)); h.c().push(uint8_t(dest>>8));
            h.c().pc=uint16_t(h.sym("audio_commit"));
            unsigned steps=0;
            while(h.c().pc!=h.sym("audio_commit_publish")) {
                if(++steps%7==0) {
                    auto resume=h.c().pc;
                    h.routine("timer1_compa_isr",true); h.c().pc=resume;
                }
                require(!h.c().data[update] && std::equal(previous.begin(),previous.end(),h.c().data.begin()+controls),
                    "sentinel transition exposed partial live controls");
                h.tick();
            }
            std::array<uint8_t,packet_bytes> packet;
            std::copy_n(h.c().data.begin()+update_controls,packet_bytes,packet.begin());
            h.tick(); h.until([&]{return h.c().pc==dest;});
            require(h.c().data[update]==128 && std::equal(previous.begin(),previous.end(),h.c().data.begin()+controls),
                "publication changed live sentinel before acceptance");
            h.routine("timer1_compa_isr",true);
            require(!h.c().data[update] && std::equal(packet.begin(),packet.end(),h.c().data.begin()+controls),
                "accepted sentinel transition lost packet bytes");
            for(unsigned ch=0;ch<4;++ch)
                require(h.amplitude(ch)==((stopped^15)&(1u<<ch) ? 255 : 31),"transition inverted stopped/muted meaning");
        }
        h.quiet();
    });
    h.test("worst pending control and reseed ISR costs",[&]{
        uint64_t copymax=0,reseedmax=0;
        std::array<uint64_t,27> ordinary_min,ordinary_max{};
        ordinary_min.fill(10000);
        std::array<uint64_t,16> mask_min,mask_max{},pending_max{};
        mask_min.fill(10000);
        unsigned initial_sp=h.c().sp(), minsp=initial_sp;
        constexpr std::array<unsigned,4> descriptors{0,0x80,0xa4,0xa5};
        constexpr std::array<unsigned,4> amplitudes{0,1,15,31};
        bool covered[27][16][4]{};
        bool amps[4]{}, signs_seen[16]{}, noise_seen[3]{};
        unsigned cases=0;
        auto check=[&](unsigned waves,unsigned stopped,unsigned descriptor,unsigned amp,unsigned signs,unsigned noise_path) {
            auto d=unsigned(std::find(descriptors.begin(),descriptors.end(),descriptor)-descriptors.begin());
            auto a=unsigned(std::find(amplitudes.begin(),amplitudes.end(),amp)-amplitudes.begin());
            require(d<4 && a<4,"unexpected ISR matrix input");
            covered[waves][stopped][d]=true;
            amps[a]=true; signs_seen[signs]=true; noise_seen[noise_path]=true;
            ++cases;
            for(unsigned ch=0;ch<4;++ch) {
                h.word(update_controls+3*ch,stopped&(1u<<ch) ? 0 : ch==3 ? 1 : 1097);
                auto wave=ch==2 ? waves/9 : ch==1 ? waves/3%3 : waves%3;
                h.c().data[update_controls+3*ch+2]=control_byte(ch,stopped&(1u<<ch) ? 255 : amp,wave);
                if(ch<3) h.c().data[update_controls+12+ch]=128;
                auto phase=uint16_t(signs&(1u<<ch) ? 0x8000 : 0);
                if(ch<3) h.word(phases+2*ch,phase);
            }
            h.word(noise,noise_path==2 ? 0x6000 : noise_path==1 ? 0x4000 : 1);
            if(!descriptor) std::copy_n(h.c().data.begin()+update_controls,packet_bytes,h.c().data.begin()+controls);
            h.c().data[update]=uint8_t(descriptor);
            auto dest=h.sym("primary_table");
            auto before_sp=h.c().sp();
            h.c().push(uint8_t(dest)); h.c().push(uint8_t(dest>>8));
            h.c().pc=uint16_t(h.sym("timer1_compa_isr"));
            h.c().data[reg::addr::SREG]&=127; h.c().prev_sreg&=127;
            auto start=h.c().cycle_count;
            unsigned path_minsp=before_sp;
            h.until([&]{
                path_minsp=std::min(path_minsp,unsigned(h.c().sp()));
                minsp=std::min(minsp,path_minsp);return h.c().pc==dest;
            });
            auto cycles=h.c().cycle_count-start+7;
            if(!descriptor) {
                mask_min[stopped]=std::min(mask_min[stopped],cycles);
                mask_max[stopped]=std::max(mask_max[stopped],cycles);
                if(!stopped) {
                    ordinary_min[waves]=std::min(ordinary_min[waves],cycles);
                    ordinary_max[waves]=std::max(ordinary_max[waves],cycles);
                }
            } else {
                auto& maximum=descriptor==0x80 ? copymax : reseedmax;
                maximum=std::max(maximum,cycles);
                pending_max[stopped]=std::max(pending_max[stopped],cycles);
            }
            require(std::equal(h.c().data.begin()+update_controls,h.c().data.begin()+update_controls+packet_bytes,
                h.c().data.begin()+controls),"pending control copy lost bytes");
            require(before_sp==h.c().sp(),"pending ISR leaked native stack");
            require(before_sp-path_minsp==(!descriptor ? 8u : 10u),"ISR native stack high-water changed");
        };
        // Every waveform/mask/descriptor triple, with independent rotating
        // amplitude/sign choices and three directed noise states on each triple.
        for(unsigned waves=0;waves<27;++waves) for(unsigned stopped=0;stopped<16;++stopped)
        for(unsigned d=0;d<4;++d) for(unsigned variant=0;variant<3;++variant)
            check(waves,stopped,descriptors[d],amplitudes[(waves+stopped+d+variant)%4],
                (waves+3*stopped+5*d+7*variant)%16,variant);
        // Directed ordinary family, stopped, copy/reseed and stack witnesses.
        // Noise timing is now independent of state and active amplitude.
        constexpr unsigned witnesses[][6]={
            {0,0,0,0,0,0},{0,0,0,1,0,1},
            {13,0,0,0,0,0},{13,0,0,1,0,1},
            {26,0,0,0,0,0},{26,0,0,1,0,1},
            {0,15,0,0,0,0},{13,0,0x80,1,0,1},{13,0,0xa4,1,0,0}
        };
        for(auto const& w : witnesses) check(w[0],w[1],w[2],w[3],w[4],w[5]);
        for(auto const& waves : covered) for(auto const& mask : waves) for(bool seen : mask)
            require(seen,"missing waveform/stopped-mask/descriptor triple");
        for(bool seen : amps) require(seen,"missing ISR amplitude");
        for(bool seen : signs_seen) require(seen,"missing ISR sign combination");
        for(bool seen : noise_seen) require(seen,"missing ISR noise path");
        std::cout<<"pending ISR matrix: "<<cases<<" cases passed\n";
        // The pulse range is three voices wholly high (161) to three wholly low with the high
        // bytes tied (206); the matrix never lands on an edge, which the pulse path test covers.
        require(copymax==282 && reseedmax==294,"pending ISR cycle target changed");
        require(ordinary_min[0]==161 && ordinary_max[0]==206,"pulse ISR cycle target changed");
        require(ordinary_min[13]==182 && ordinary_max[13]==182,"triangle ISR cycle target changed");
        require(ordinary_min[26]==170 && ordinary_max[26]==170,"saw ISR cycle target changed");
        require(mask_min[15]==77 && mask_max[15]==77,"all-stopped ISR cycle target changed");
        require(initial_sp-minsp==10,"pending ISR native stack changed");
        std::cout<<"worst pending ISR: copy "<<copymax<<", reseed "<<reseedmax
            <<" cycles; native stack "<<initial_sp-minsp<<" bytes\n";
        for(unsigned index : {0u,13u,26u})
            std::cout<<"ordinary ISR waveform "<<index<<": "<<ordinary_min[index]<<".."<<ordinary_max[index]<<" cycles\n";
        for(unsigned mask=0;mask<16;++mask)
            std::cout<<"stopped mask "<<mask<<": ordinary "<<mask_min[mask]<<".."<<mask_max[mask]
                <<", pending maximum "<<pending_max[mask]<<" cycles\n";
    });
    h.test("reseed publication is atomic and preserves every ISR register",[&]{
        h.play({8,0,0x88,0x00,0x10,0x8a,37,0,0x80,0x8a,37,255,0,1},0x20000,false,0);
        h.word(noise,0xf123);
        h.c().st(reg::addr::TIMSK1,2);
        h.c().data[pending]=1;
        h.routine("audio_service_func");
        require(h.c().data[update]==(0x80|37) && h.word(noise)==0xf123,
            "foreground modified live noise before ISR consumption");
        std::fill_n(h.c().data.begin()+private_end,72,0xa5);
        auto zero=h.c().data[2]; h.c().data[2]=0x5a;
        auto regs=h.c().data; auto sp=h.c().sp();
        auto normalmin=h.isrmin, normalmax=h.isrmax;
        auto cycles=h.synth_sample();
        h.isrmin=normalmin; h.isrmax=normalmax;
        require(h.c().data[update]==0 && h.word(noise)==noise_next(seed_state(37)),
            "ISR did not reseed before its next noise sample");
        for(unsigned r=0;r<32;++r) require(h.c().data[r]==regs[r],"reseed ISR corrupted registers");
        require(h.c().sp()==sp,"reseed ISR leaked stack");
        h.c().data[2]=zero;
        h.c().data[pending]=1;
        h.routine("audio_service_func");
        require(h.c().data[update]==(0x80|37),"repeated seed-only update was not published");
        h.routine("timer1_compa_isr",true);
        require(h.word(noise)==noise_next(seed_state(37)),"repeated retrigger did not reset pattern");
        h.quiet();
        std::cout<<"noise reseed pending ISR: "<<cycles<<" cycles\n";
    });
    h.test("publish complete chords while preserving oscillator phase",[&]{
        h.c().data[music+5]=1;

        for(unsigned ch=0;ch<4;++ch) {
            h.word(notes+4*ch,h.increment(48+ch));
            h.c().data[notes+4*ch+2]=uint8_t(12+ch+(ch==0 ? 96 : ch==2 ? 32 : 0));
            h.c().data[notes+4*ch+3]=uint8_t(32+ch*16);
        }
        std::array<uint8_t,packet_bytes> old_controls;
        std::copy_n(h.c().data.begin()+controls,packet_bytes,old_controls.begin());
        for(unsigned ch=0;ch<4;++ch)
            require(old_controls[3*ch+2]==255 && h.word(controls+3*ch)==0,
                "stopped-to-active publication did not start from sentinels");
        // Keep the timer clock stopped while injecting interrupts into staging.
        // Its enabled mask makes commit publish asynchronously as in playback.
        h.c().st(reg::addr::TIMSK1,2);
        auto dest=h.sym("primary_table");
        h.c().push(uint8_t(dest)); h.c().push(uint8_t(dest>>8));
        h.c().pc=uint16_t(h.sym("audio_commit"));
        unsigned steps=0, injected=0;
        while(h.c().pc!=h.sym("audio_commit_publish")) {
            require(h.c().data[reg::addr::SREG]&128,"staging disabled interrupts");
            require(h.c().data[update]==0,"staging published an incomplete packet");
            if(++steps%19==0) {
                auto resume=h.c().pc;
                h.routine("timer1_compa_isr",true);
                h.c().pc=resume;
                ++injected;
            }
            require(std::equal(old_controls.begin(),old_controls.end(),h.c().data.begin()+controls),
                "ISR observed partially staged controls");
            h.tick();
        }
        require(injected>=4,"did not interrupt enough staging operations");
        std::array<uint8_t,packet_bytes> packet;
        std::copy_n(h.c().data.begin()+update_controls,packet_bytes,packet.begin());
        require(packet[2]==control_byte(0,12,2) && packet[5]==control_byte(1,13,0) &&
            packet[8]==control_byte(2,14,1) && packet[11]==control_byte(3,15,0),
            "staging did not pack independent waveform bits");
        auto publication=h.c().cycle_count;
        h.tick();
        require(h.c().cycle_count-publication==2 && h.c().data[update]==0x80,
            "publication is not a single two-cycle descriptor store");
        h.until([&]{return h.c().pc==dest;});
        require(std::equal(old_controls.begin(),old_controls.end(),h.c().data.begin()+controls),
            "foreground publication modified live controls");
        // Reusing the complete formatter/text workspace must not corrupt a packet.
        std::fill_n(h.c().data.begin()+private_end,72,0xa5);
        auto zero=h.c().data[2]; h.c().data[2]=0x5a;
        auto regs=h.c().data; auto sp=h.c().sp();
        std::array<uint16_t,3> previous_phase;
        for(unsigned ch=0;ch<3;++ch) previous_phase[ch]=h.word(phases+2*ch);
        auto previous_noise=h.word(noise);
        auto cycles=h.routine("timer1_compa_isr",true)+7;
        require(cycles<1024,"update ISR overran the next PWM deadline");
        for(unsigned r=0;r<32;++r) require(h.c().data[r]==regs[r],"update ISR corrupted registers");
        require(h.c().sp()==sp,"update ISR leaked stack");
        require(h.c().data[update]==0 &&
            std::equal(packet.begin(),packet.end(),h.c().data.begin()+controls),
            "ISR failed to accept the complete persistent packet");
        for(unsigned ch=0;ch<3;++ch)
            require(h.word(phases+2*ch)==uint16_t(previous_phase[ch]+h.word(controls+3*ch)),"ISR reset a phase");
        require(h.word(noise)==noise_next(previous_noise),"publication reset noise state");
        h.routine("timer1_compa_isr",true); // next synthesis, no pending packet
        require(h.word(noise)==noise_next(noise_next(previous_noise)),"acknowledged publication reset noise state");
        for(unsigned ch=0;ch<3;++ch)
            require(h.word(phases+2*ch)==uint16_t(previous_phase[ch]+2*h.word(controls+3*ch)),
                "acknowledged update changed oscillator progression");
        h.c().data[2]=zero;
        h.quiet();
        std::cout<<"four-voice handoff ISR including entry/vector: "<<cycles<<" cycles\n";
    });
    h.test("back-to-back commits acknowledge before reusing the packet",[&]{
        h.c().data[music+5]=1;

        for(unsigned ch=0;ch<4;++ch) {
            h.word(notes+4*ch,h.increment(48+ch));
            h.c().data[notes+4*ch+2]=uint8_t(12+(ch==0 || ch==2 ? 32 : 0));
        }
        h.c().st(reg::addr::TIMSK1,2);
        h.routine("audio_commit");
        std::array<uint8_t,packet_bytes> first;
        std::copy_n(h.c().data.begin()+update_controls,packet_bytes,first.begin());
        require(first[2]==control_byte(0,12,1) && first[5]==control_byte(1,12,0) &&
            first[8]==control_byte(2,12,1),"first packet lost waveform selection");
        require(h.c().data[update]==0x80,"first commit did not publish a packet");
        for(unsigned ch=0;ch<4;++ch) h.c().data[notes+4*ch+2]=uint8_t(7+(ch==1 ? 32 : 0));
        h.c().st(reg::addr::TCNT1H,0); h.c().st(reg::addr::TCNT1L,0);
        h.c().st(reg::addr::TIFR1,2);
        h.c().st(reg::addr::TCCR1B,10);
        auto elapsed=h.routine("audio_commit");
        require(elapsed>=2048,"second commit failed to wait for the pending packet");
        require(h.c().data[update]==0x80 &&
            std::equal(first.begin(),first.end(),h.c().data.begin()+controls),
            "second commit overwrote or lost the first pending update");
        h.quiet();
        auto phase=h.word(phases);
        h.routine("timer1_compa_isr",true);
        require(h.amplitude(0)==7 && h.waveforms()==2 && h.word(phases)==uint16_t(phase+h.word(controls)),
            "volume update inherited the previous packet's phase reset");
        // Disable with another packet outstanding, then re-enable without replay.
        h.c().st(reg::addr::TIMSK1,2);
        h.c().data[notes+2]=19;
        h.routine("audio_commit");
        require(h.c().data[update]==0x80,"disable fixture lacks a pending packet");
        h.command(7,0,0,false);
        require(h.c().data[update]==0 && h.c().data[reg::addr::TIMSK1]==0,
            "disabled output left an unacknowledged packet");
        for(unsigned ch=0;ch<4;++ch) require(h.amplitude(ch)==255,"disable left a live voice");
        h.command(6);
        h.synth_sample();
        for(unsigned ch=0;ch<4;++ch) require(h.amplitude(ch)==255,"enable replayed a stale packet");
        h.quiet();
    });
    h.test("disabled interrupts apply pending and new controls without waiting",[&]{
        h.c().data[music+5]=1;
        h.word(notes,h.increment(60)); h.c().data[notes+2]=11|32;

        h.c().st(reg::addr::TIMSK1,2);
        h.routine("audio_commit");
        require(h.c().data[update]==0x80,"IRQ-disabled fixture lacks a pending packet");
        h.c().data[notes+2]=9;
        h.c().data[reg::addr::SREG]&=0x7f; h.c().prev_sreg&=0x7f;
        auto preserved_phase=h.word(phases);
        h.routine("audio_commit");
        require(h.c().data[update]==0 && h.amplitude(0)==9 && !(h.waveforms()&1) && h.word(phases)==preserved_phase,
            "IRQ-disabled commit did not drain and replace controls");
        require(!(h.c().data[reg::addr::SREG]&128),"commit unexpectedly enabled interrupts");
        h.quiet();
        h.c().data[reg::addr::SREG]|=128; h.c().prev_sreg|=128;
    });
}
void automatic(harness& h) {
    const auto timer1_pc=h.sym("timer1_compa_isr"), service_pc=h.sym("audio_service_func");
    h.test("FX bursts and buffered event timing",[&]{
        std::vector<uint8_t> bytes(96);
        for(unsigned i=0;i<bytes.size();++i) bytes[i]=uint8_t(i*13);
        h.asset(0x23000,bytes);
        for(unsigned count : {10,16,32,64}) {
            h.c().data[24]=0; h.c().data[25]=0x30; h.c().data[26]=2;
            h.c().data[0]=uint8_t(count); h.c().data[1]=0;
            h.word(30,0x100);
            auto t=h.routine("fx_read_program_bytes_func");
            require(std::equal(bytes.begin(),bytes.begin()+count,h.c().data.begin()+0x100),"FX burst corrupted data");
            std::cout<<count<<" byte FX burst: "<<t<<" cycles\n";
        }
        unsigned interrupted_reads=0;
        for(unsigned phase=0;phase<32;++phase) {
            h.quiet();
            h.c().data[24]=0; h.c().data[25]=0x30; h.c().data[26]=2;
            h.c().data[0]=64; h.c().data[1]=0; h.word(30,0x100);
            h.c().st(reg::addr::TCNT1H,0);
            h.c().st(reg::addr::TCNT1L,uint8_t(127-phase));
            h.c().st(reg::addr::TIFR1,2);
            h.c().st(reg::addr::TCCR1B,10); h.c().st(reg::addr::TIMSK1,2);
            auto dest=h.sym("primary_table");
            h.c().push(uint8_t(dest)); h.c().push(uint8_t(dest>>8));
            h.c().pc=uint16_t(h.sym("fx_read_program_bytes_func"));
            while(h.c().pc!=dest) {
                if(h.c().pc==timer1_pc && h.c().spi_busy) ++interrupted_reads;
                h.tick();
            }
            require(std::equal(bytes.begin(),bytes.begin()+64,h.c().data.begin()+0x100),"interrupt corrupted FX burst");
        }
        require(interrupted_reads>0,"SPI interruption test did not interrupt an active transfer");
        h.quiet();
        std::cout<<"FX reads interrupted with SPI active: "<<interrupted_reads<<"\n";
        h.quiet();
        h.word(16,music);
        h.c().data[music+0]=0;
        h.c().data[music+1]=0x30;
        h.c().data[music+2]=2;
        h.c().data[private_end]=0x5a;
        h.c().data[event_buffer+18]=0xa5;
        auto t=h.routine("audio_read_event");
        require(std::equal(bytes.begin(),bytes.begin()+18,h.c().data.begin()+event_buffer),
            "event burst was corrupted");
        require(h.word(music+0)==0x3000 && h.c().data[music+2]==2,
            "event burst changed the logical cursor before parsing");
        require(h.word(26)==event_buffer,"event burst did not initialize the postincrement pointer");
        require(h.c().data[private_end]==0x5a && h.c().data[event_buffer+18]==0xa5,
            "event burst overwrote its scratch boundaries");
        std::cout<<"18-byte event fetch: "<<t<<" cycles\n";
    });
    h.test("seek overhead and SPI continuation",[&]{
        auto measure=[&](char const* name){h.quiet();h.c().pc=uint16_t(h.sym(name));auto start=h.c().cycle_count;h.tick();h.until([&]{return h.boundary();});return h.c().cycle_count-start;};
        h.c().data[pending]=0;
        // The pending-tick poll runs inside the command-to-address gap, so an
        // idle poll adds nothing: ldi + chip-select cbi + OUT (3), the
        // 18/18/18/17/17-cycle command, address and dummy cadence, and the
        // nine-cycle dispatch of the first opcode.
        auto bare=measure("seek_and_dispatch_func_disabled");
        require(bare==100,"seek length changed or the pending-tick poll no longer fits the command gap");
        auto hooked=bare;
        h.c().data[pending]=1;
        auto inactive=measure("seek_and_dispatch_func_disabled");
        std::cout<<"inactive pending-tick seek overhead: "<<inactive-bare<<" cycles\n";
        h.play_midi({1,0,1,60,99,0,1}); h.c().data[pending]=1;
        std::cout<<"active countdown seek overhead: "<<measure("seek_and_dispatch_func_disabled")-bare<<" cycles\n";
        h.command(14,1);
        h.play_midi({15,0,15,60,64,67,36,1,15,61,65,68,37,9,0,1});
        auto pc=h.word(4)|(uint32_t(h.c().data[6])<<16);
        h.c().data[pending]=3;
        measure("seek_and_dispatch_func_disabled");
        require((h.word(4)|(uint32_t(h.c().data[6])<<16))==pc,"seek changed continuation PC");
        auto flashpc=(uint32_t(h.word(0xa00))<<8)+pc;
        auto& flash=h.e->peripherals.fx;
        auto opcode=(*flash.sectors[flashpc/4096])[flashpc%4096];
        require(h.c().pc==h.sym("primary_table")+4*opcode,"wrong opcode after song SPI reads");
        std::cout<<"inactive seek hook: "<<hooked-bare<<" cycles\n";
    });
    h.test("autonomous idle/timer coincidence/SPI",[&]{
        h.command(14,1);
        h.play_midi({15,0,15,60,64,67,36,4,15,61,65,68,37,4,0,1});
        h.command(6);
        h.c().st(reg::addr::TCCR0B,3); h.c().st(reg::addr::TIMSK0,2);
        h.c().data[pending]=0; h.c().data[0xa16]=0;
        h.routine("interp_delay_17");
        h.c().pc=uint16_t(h.sym("seek_and_dispatch_func"));
        auto end=h.c().cycle_count+1600000;
        uint64_t last=h.c().cycle_count;
        while(h.c().cycle_count<end) {
            if(h.c().pc==service_pc) { h.latencymax=std::max(h.latencymax,h.c().cycle_count-last); last=h.c().cycle_count; }
            h.tick();
        }
        require(h.c().data[music+5]==1,"idle music failed");
        if(h.c().data[pending]>1) {
            std::cerr<<"idle diagnostics: pending="<<unsigned(h.c().data[pending])<<" nativePC="<<std::hex<<h.c().pc*2<<" guestPC="<<(h.word(4)|(uint32_t(h.c().data[6])<<16))<<std::dec<<" serviceGap="<<h.latencymax<<"\n";
            require(false,"idle sequencer starvation");
        }
        require(h.word(noise)!=0,"noise stuck during interrupts");
        // Finish a real wakeup/dispatch before replacing PC in quiet(); the
        // elapsed-time cutoff can land inside SLEEP or an interrupt handler.
        h.until([&]{return h.boundary();});
        h.c().st(reg::addr::TIMSK0,0); h.c().st(reg::addr::TCCR0B,0); h.quiet();
    });
}
void phase_alignment(char** args) {
    harness h(args);
    auto& c=h.c();
    auto deadline=[&](auto const& timer,unsigned divider) {
        auto ticks=timer.ocrNa>timer.tcnt ? timer.ocrNa-timer.tcnt :
            timer.top+1+timer.ocrNa-timer.tcnt;
        return c.timer_sync.prev_update_cycle+divider-c.timer_sync.prescaler_cycle%divider+
            uint64_t(ticks-1)*divider;
    };
    unsigned minimum=128,maximum=0;
    unsigned cases=0;
    // Directed millisecond-counter boundaries and every sub-tick prescaler phase.
    for(unsigned selected=0;selected<2;++selected)
    for(unsigned counter : {0u,1u,2u,7u,63u,127u,128u,248u,249u}) for(unsigned phase=0;phase<64;++phase) {
        h.quiet();
        h.command(13,1-selected);
        c.st(reg::addr::TIMSK0,0);
        c.st(reg::addr::TCCR0B,3);
        c.update_sync_timers();
        c.timer_sync.prescaler_cycle=phase;
        c.st(reg::addr::TCNT0,uint8_t(counter));
        c.st(reg::addr::TIFR0,2);
        auto begin=c.timer_sync.prev_update_cycle;
        auto prescaler=c.timer_sync.prescaler_cycle;
        h.routine("audio_enable");
        c.update_sync_timers();
        auto startup_gap=unsigned((deadline(c.timer1,8)-deadline(c.timer0,64))&127);
        require(startup_gap>=64 && startup_gap<=120 && startup_gap%8==0,
            "startup alignment left a Timer0 collision window");
        h.command(13,selected,0,false);
        c.update_sync_timers();
        auto elapsed=c.cycle_count-begin;
        require(c.timer0.tcnt==(counter+(prescaler%64+elapsed)/64)%250,
            "audio phase alignment changed the millisecond counter");
        require(c.timer_sync.prescaler_cycle==(prescaler+elapsed)%1024,
            "audio phase alignment reset the shared prescaler");
        auto due=deadline(c.timer1,8);
        unsigned gap=unsigned((due-deadline(c.timer0,64))&127);
        minimum=std::min(minimum,gap); maximum=std::max(maximum,gap);
        if(gap<64 || gap>120 || gap%8)
            std::cerr<<"phase diagnostics: counter="<<counter<<" subphase="<<phase
                <<" gap="<<gap<<" Timer0="<<c.timer0.tcnt<<" Timer1="<<c.timer1.tcnt
                <<" prescaler="<<c.timer_sync.prescaler_cycle<<" elapsed="<<elapsed<<'\n';
        require(gap>=64 && gap<=120 && gap%8==0,
            "audio phase alignment left a Timer0 collision window");
        ++cases;
    }
    std::cout<<"Timer1 startup/rate-switch alignment: "<<cases<<" rate/counter/prescaler combinations, "
        <<minimum<<".."<<maximum<<" cycles modulo 128\n";
}
void idle_continuation(char** args) {
    for(unsigned pc : {0x7000u,0xfffeu})
    for(bool active : {false,true}) for(bool service : {false,true}) {
        harness h(args);
        if(active) {
            h.command(14,1);
            h.play_midi({1,0,1,60,128,0,1});
        }
        h.asset(pc,{0xd7,0x2a,0x00}); // SYS IDLE, then MOV r4,r4.
        h.word(4,uint16_t(pc)); h.c().data[6]=uint8_t(pc>>16);
        h.c().pc=uint16_t(h.sym("seek_and_dispatch_func")); h.tick();
        h.until([&]{return h.boundary();});
        for(unsigned i=8;i<24;++i) h.c().data[i]=uint8_t(0x31+i*7);
        h.c().data[reg::addr::GPIOR0]=5;
        auto regs=h.c().data; auto sp=h.c().sp();
        h.c().data[pending]=0; h.c().data[0xa16]=service?3:0;
        h.word(0xa05,40000);
        h.c().st(reg::addr::TCCR0B,3); h.c().st(reg::addr::TIMSK0,2);
        h.tick(); h.until([&]{return h.boundary();});
        require((h.word(4)|(uint32_t(h.c().data[6])<<16))==pc+2,
            "idle dispatched its service operand instead of the following opcode");
        for(unsigned i=8;i<24;++i)
            require(h.c().data[i]==regs[i],"idle corrupted guest registers");
        require(h.word(0xa05)==40001,"idle did not return on the first millisecond tick");
        require(h.c().data[reg::addr::GPIOR0]==5,"idle corrupted guest flags");
        require(h.c().sp()==sp,"idle leaked native stack");
        require(h.c().data[pending]==0,"idle failed to service pending audio ticks");
    }
    std::cout<<"SYS IDLE continuation: eight audio/wakeup/PC-carry cases passed\n";
}
void idle_sleep_race(char** args) {
    for(bool audio_wakeup : {false,true}) {
        harness h(args);
        auto& cpu=h.c();
        constexpr unsigned pc=0x7000;
        h.asset(pc,{0xd7,0x2a,0x00});
        h.word(4,pc); cpu.data[6]=0;
        cpu.pc=uint16_t(h.sym("seek_and_dispatch_func")); h.tick();
        h.until([&]{return h.boundary();});
        cpu.st(reg::addr::TCCR0B,0);
        cpu.st(reg::addr::TIMSK0,0);
        cpu.st(reg::addr::TIFR0,2);
        cpu.st(reg::addr::TCCR1B,0);
        cpu.st(reg::addr::TIMSK1,0);
        cpu.st(reg::addr::TIFR1,2);
        h.word(0xa05,0x00ff);
        auto sleep_pc=h.sym("sys_idle_sleep");
        h.tick();
        h.until([&]{return cpu.active && cpu.pc==sleep_pc;},256);
        require(cpu.data[reg::addr::SMCR]==1,"idle did not arm sleep");
        require(cpu.data[reg::addr::SREG]&128,"idle masked interrupts");
        if(audio_wakeup) {
            h.tick();
            require(!cpu.active,"idle did not sleep");
            cpu.st(reg::addr::TIMSK1,2);
            cpu.data[reg::addr::TIFR1]|=2;
            cpu.peripheral_queue.schedule(cpu.cycle_count,PQ_INTERRUPT);
            h.tick();
            require(cpu.just_interrupted && cpu.pc==0x22,"expected an audio wakeup");
            h.until([&]{return cpu.active && cpu.pc==sleep_pc;},256);
            require(cpu.data[reg::addr::SMCR]==1,"audio disarmed idle sleep");
            require(h.word(0xa05)==0x00ff,"audio advanced the millisecond clock");
        }
        // Deliver a Timer0 tick after arming sleep, just before SLEEP executes.
        cpu.st(reg::addr::TIMSK0,2);
        cpu.data[reg::addr::TIFR0]|=2;
        cpu.peripheral_queue.schedule(cpu.cycle_count,PQ_INTERRUPT);
        h.tick();
        require(cpu.just_interrupted && cpu.pc==0x2a,"expected Timer0 before SLEEP");
        h.until([&]{return cpu.active && cpu.pc==sleep_pc;},256);
        require(cpu.data[reg::addr::SMCR]==0,"Timer0 did not disarm sleep");
        h.tick();
        require(cpu.active,"CPU went to sleep after the tick");
        h.until([&]{return h.boundary();},256);
        require(h.word(4)==pc+2,"idle resumed at the wrong guest PC");
        require(h.word(0xa05)==0x0100,"idle lost the tick at clock-byte wrap");
        require(cpu.data[reg::addr::SMCR]==0,"idle left sleep enabled");
    }
    std::cout<<"SYS IDLE: audio wakeup and Timer0 before SLEEP passed\n";
}
void demo(char** args, bool toggle_rates=false) {
    harness h(args,false);
    auto& cpu=h.c();
    const auto service_pc=h.sym("audio_service_func"), display_pc=h.sym("sys_display_impl");
    const auto timer1_pc=h.sym("timer1_compa_isr"), synthesis_pc=h.sym("timer1_synthesis");
    auto begin=cpu.cycle_count;
    uint64_t last=begin, maxgap=0;
    unsigned frames=0, samples=0, synthesized=0, minsp=0xaff;
    bool effect=false, paused=false, resumed=false;
    bool selected_8khz=false, returned_16khz=false;
    auto update_buttons=[&](unsigned ms) {
        cpu.data[reg::addr::PINB]=toggle_rates &&
            ((ms>=145 && ms<185)||(ms>=285 && ms<325)) ? 0 : 16;
        cpu.data[reg::addr::PINE]=toggle_rates && (ms>=40 && ms<80) ? 0 : 64;
        cpu.data[reg::addr::PINF]=toggle_rates &&
            ((ms>=90 && ms<130)||(ms>=210 && ms<250)) ? 0x70 : 0xf0;
    };
    uint64_t next_ms_cycle=begin+16000;
    unsigned ms=0;
    update_buttons(0);
    while(cpu.cycle_count-begin<(toggle_rates ? 6400000u : 1600000u)) {
        while(cpu.cycle_count>=next_ms_cycle) {
            ++ms; next_ms_cycle+=16000; update_buttons(ms);
        }
        if(cpu.pc==service_pc) {
            maxgap=std::max(maxgap,cpu.cycle_count-last); last=cpu.cycle_count;
        }
        if(cpu.pc==display_pc) ++frames;
        if(cpu.pc==timer1_pc) ++samples;
        if(cpu.pc==synthesis_pc) ++synthesized;
        minsp=std::min(minsp,unsigned(cpu.sp()));
        effect|=cpu.data[sfx+5]==1;
        paused|=cpu.data[music+5]==2;
        resumed|=paused && cpu.data[music+5]==1;
        selected_8khz|=cpu.data[rate]==0;
        returned_16khz|=selected_8khz && cpu.data[rate]==1;
        h.tick();
    }
    require(frames>=(toggle_rates ? 20u : 4u),"demo failed to render at its configured frame rate");
    // 400 ms at 15625 Hz minus about 120 ms at half rate = 5312.5;
    // allow one frame of transition uncertainty (about 130 samples) each way.
    require(toggle_rates ? (samples>=5150 && samples<=5450) : (samples>=1530 && samples<=1565),
        "demo sample clock lost interrupts");
    require(synthesized==samples,"demo output and synthesis clocks differ");
    require(toggle_rates ? (selected_8khz && returned_16khz && cpu.data[rate]==1) : !selected_8khz,
        "demo did not retain 16 kHz by default or toggle both rates");
    if(toggle_rates) require(effect && paused && resumed,"demo button controls failed");
    else require(!effect && !paused && !resumed,"default demo unexpectedly changed playback state");
    require(minsp>=scratch_end,"demo native stack collided with private workspace");
    require(cpu.data[music+5]==1,"demo music did not continue automatically");
    std::cout<<"animated demo"<<(toggle_rates ? " with rate toggles (400 ms)" : " smoke (100 ms)")<<": "<<frames<<" frames, "<<samples<<" outputs, "
        <<synthesized<<" synthesis samples, service gap "
        <<maxgap/16000.<<" ms, native stack "<<0xb00-minsp<<" bytes"
        <<(toggle_rates ? "; SFX/pause/resume passed\n" : "; default playback smoke passed\n");
}
void formatter(char** args) {
    harness h(args,false);
    const auto seek_dispatch_pc=h.sym("seek_and_dispatch_func"), sys_audio_pc=h.sym("sys_audio_impl");
    unsigned minsp=0xaff, tone_calls=0;
    bool audio_entry_seen=false;
    auto begin=h.c().cycle_count;
    while(!h.c().autobreaks.test(AB_BREAK) && h.c().cycle_count-begin<32000000) {
        minsp=std::min(minsp,unsigned(h.c().sp()));
        if(h.c().pc==seek_dispatch_pc) audio_entry_seen=false;
        if(h.c().pc==sys_audio_pc && !audio_entry_seen) {
            // An interrupt can return to this entry before its first instruction.
            audio_entry_seen=true;
            if(h.c().data[22]!=10) { h.tick(true); continue; }
            // Call 0 is the initial pulse tone, calls 1..256 cover every MIDI note,
            // then the triangle and explicit-duty pulse wrappers follow. Every direct
            // tone uses the default tonal SFX channel, physical channel 1.
            unsigned note=69, amplitude=31, duty=128, channel=1, ticks=0;
            bool triangle=false;
            if(tone_calls>=1 && tone_calls<=256) {
                note=(tone_calls-1)%256;
                amplitude=17;
            } else if(tone_calls==257) {
                amplitude=20|32; triangle=true;
            } else if(tone_calls==258) {
                amplitude=20; duty=64;
            }
            if(tone_calls>=259) {
                static const unsigned durations[]={0,1,4,5,1024,65535};
                unsigned variant=(tone_calls-259)%6;
                unsigned duration=durations[(tone_calls-259)/6];
                amplitude=20;
                triangle=variant%3==1;
                if(triangle) amplitude|=32;
                if(variant%3==2) duty=64;
                ticks=variant<3 ? (duration+3)/4 : duration;
            }
            auto pitch=note>=24 && note<=95 ? h.increment(note) : 0;
            if(h.c().data[16]!=channel || h.word(18)!=pitch || h.c().data[20]!=amplitude
                || (!triangle && h.c().data[17]!=duty) || h.word(8)!=ticks) {
                std::ostringstream error;
                error<<"guest tone wrapper call "<<tone_calls<<": channel="<<h.word(16)
                    <<", pitch="<<h.word(18)<<" (expected "<<pitch<<"), amplitude="<<h.word(20)
                    <<", ticks="<<h.word(8)<<" (expected "<<ticks<<"), duty="<<h.c().data[17]<<" (expected "<<duty<<")";
                throw std::runtime_error(error.str());
            }
            ++tone_calls;
        }
        h.tick(true);
    }
    require(h.c().autobreaks.test(AB_BREAK),"audio formatter workload did not finish");
    require(tone_calls==295,"guest tone wrappers did not cover all notes and waveforms");
    require(minsp>=scratch_end,"formatter/audio interrupts collided with private workspace");
    std::cout<<"libm/formatter with sample interrupts: native stack "<<0xb00-minsp<<" bytes\n";
}
// The tile map service nests deeper in the native stack than a single draw. Run its
// fixture with the sample interrupts active and require that the deepest stack
// stays clear of the private workspace.
void tilemap_stack(char** args) {
    harness h(args,false);
    unsigned minsp=0xaff;
    auto begin=h.c().cycle_count;
    while(!h.c().autobreaks.test(AB_BREAK) && h.c().cycle_count-begin<400000000) {
        minsp=std::min(minsp,unsigned(h.c().sp()));
        h.tick(true);
    }
    require(h.c().autobreaks.test(AB_BREAK),"tile map audio workload did not finish");
    require(minsp>=scratch_end,"tile map and audio interrupts collided with private workspace");
    std::cout<<"tile map with sample interrupts: native stack "<<0xb00-minsp<<" bytes\n";
}
// Direct compiled-asset/API validation intentionally excludes demo UI navigation/rendering.
void playlist_assets(char** args) {
    harness h(args,false);
    auto& cpu=h.c();
    const auto seek_dispatch_pc=h.sym("seek_and_dispatch_func"), sys_audio_pc=h.sym("sys_audio_impl");
    const auto primary_pc=h.sym("primary_table");
    auto boundary=[&]{return cpu.pc>=primary_pc && cpu.pc<primary_pc+1024 && (cpu.pc-primary_pc)%4==0;};
    std::ifstream image(args[3],std::ios::binary);
    std::vector<uint8_t> bytes((std::istreambuf_iterator<char>(image)),{});
    std::vector<unsigned> commands;
    std::vector<uint32_t> starts;
    bool audio_entry_seen=false, in_flight=false;
    unsigned command=0, minsp=0xaff, saved_sp=0, saved_guest_sp=0;
    uint32_t pointer=0;
    auto saved=cpu.data;
    auto begin=cpu.cycle_count;
    while(!cpu.autobreaks.test(AB_BREAK) && cpu.cycle_count-begin<2000000) {
        minsp=std::min(minsp,unsigned(cpu.sp()));
        require(h.word(28)>=0x100 && h.word(28)<=0xa00,"playlist guest stack out of bounds");
        if(in_flight && boundary()) {
            for(unsigned r=2;r<24;++r) require(cpu.data[r]==saved[r],"playlist SYS corrupted registers");
            require(cpu.sp()==saved_sp && h.word(28)==saved_guest_sp &&
                cpu.data[reg::addr::GPIOR0]==saved[reg::addr::GPIOR0],"playlist SYS corrupted stack/flags");
            if(command==0) {
                require(cpu.data[music+5]==1 && cpu.data[music+6]==bytes.at(pointer),
                    "playlist asset ownership/playback did not load");
            }
            if(command==3) require(cpu.data[music+5]==2,"playlist pause did not complete");
            if(command==4) require(cpu.data[music+5]==1,"playlist resume did not complete");
            if(command==13) require(cpu.data[rate]==0,"playlist rate command did not complete");
            if(command==14) require(cpu.data[music_loop]!=0,"playlist loop command did not complete");
            in_flight=false;
        }
        if(cpu.pc==seek_dispatch_pc) audio_entry_seen=false;
        if(cpu.pc==sys_audio_pc && !audio_entry_seen) {
            require(!in_flight,"playlist SYS overlap");
            audio_entry_seen=true; in_flight=true;
            command=h.word(22); commands.push_back(command);
            saved=cpu.data; saved_sp=cpu.sp(); saved_guest_sp=h.word(28);
            if(command==0) {
                pointer=h.word(16)|(uint32_t(cpu.data[18])<<16);
                require(pointer>0 && pointer<bytes.size() && pointer<=0xffffff,"playlist asset pointer out of range");
                starts.push_back(pointer);
            }
        }
        h.tick(true);
    }
    require(cpu.autobreaks.test(AB_BREAK) && !in_flight,"playlist fixture did not complete");
    const std::vector<unsigned> expected={14,0,8,0,13,8,0,8,0,3,8,0,3,8,0,3,8,0,3,8,0,3,4};
    require(commands==expected,"playlist audio API order/pause reapplication changed");
    require(starts.size()==8 && starts[0]==starts[2] && starts[0]==starts[7] && starts[1]==starts[6],
        "playlist asset sequence/wrap relations changed");
    auto unique=starts; std::sort(unique.begin(),unique.end());
    unique.erase(std::unique(unique.begin(),unique.end()),unique.end());
    require(unique.size()==5,"playlist did not exercise all five compiled assets");
    require(cpu.data[music_loop]!=0 && cpu.data[rate]==0 && cpu.data[music+5]==1,
        "playlist final loop/rate/playback state changed");
    require(minsp>=scratch_end,"playlist native stack collided with private workspace");
    std::cout<<"playlist compiled asset and audio API validation: eight starts, five assets, pause/resume and 8 kHz retained; "
        <<(cpu.cycle_count-begin)/16000.<<" ms, native stack "<<0xb00-minsp<<" bytes\n";
}
// Optional listening/analysis capture uses the actual timers, sequencer and
// emulator PWM audio path. Optional rate selection supports A/B captures.
void capture(char** args, bool select_rate, bool loop) {
    char* firmware_args[]{args[0],args[2],args[3],args[4]};
    harness h(firmware_args,true,0);
    std::ifstream song_file(args[5],std::ios::binary);
    require(bool(song_file),"capture song unavailable");
    std::vector<uint8_t> song((std::istreambuf_iterator<char>(song_file)),{});
    if(select_rate) h.command(13,std::stoul(args[8]));
    h.command(5,64);
    h.command(14,unsigned(loop));
    h.play(song,0x20000,false,0);
    h.command(6);
    h.c().st(reg::addr::TCCR0B,3); h.c().st(reg::addr::TIMSK0,2);
    h.c().data[pending]=0; h.c().data[0xa16]=0;
    h.routine("interp_delay_17");
    h.c().pc=uint16_t(h.sym("seek_and_dispatch_func"));
    auto begin=h.c().cycle_count;
    h.c().sound_buffer.clear();
    h.c().sound_prev_cycle=begin;
    h.c().sound_cycle=0;
    auto seconds=std::stoul(args[7]);
    require(seconds>0 && seconds<=60,"capture duration must be 1..60 seconds");
    const auto timer1_pc=h.sym("timer1_compa_isr"), output_pc=h.sym("timer1_output_done");
    unsigned interrupts=0;
    // Independent logical endpoint trace, before PWM reconstruction/gain.
    // The endpoint written by this ISR is the previous held sample.
    std::ofstream logical(std::string(args[6])+".logical.csv");
    require(bool(logical),"cannot create logical capture trace");
    logical<<"cycle,endpoint\n";
    while(h.c().cycle_count-begin<seconds*16000000ull) {
        if(h.c().pc==timer1_pc) ++interrupts;
        if(h.c().pc==output_pc)
            logical<<h.c().cycle_count-begin<<','<<unsigned(h.c().data[held_sample])<<'\n';
        h.tick();
    }
    auto const& samples=h.c().sound_buffer;
    std::ofstream out(args[6],std::ios::binary);
    require(bool(out),"cannot create capture WAV");
    auto u16=[&](unsigned value) {
        out.put(char(value)); out.put(char(value>>8));
    };
    auto u32=[&](unsigned value) { u16(value); u16(value>>16); };
    unsigned bytes=unsigned(samples.size()*2);
    out.write("RIFF",4); u32(36+bytes); out.write("WAVEfmt ",8);
    u32(16); u16(1); u16(1); u32(50000); u32(100000); u16(2); u16(16);
    out.write("data",4); u32(bytes);
    // Identical fixed gain for both captures; no per-file normalization.
    for(auto sample : samples) u16(unsigned(std::clamp(int(sample)*16,-32768,32767)));
    require(bool(out),"capture WAV write failed");
    std::cout<<args[6]<<": "<<samples.size()<<" samples at 50000 Hz, "
        <<interrupts<<" output interrupts\n";
}
// Deterministic oracle: the real audio sequencer/foreground preparation and AVR
// synthesis ISR, with event publication at exact logical 4ms boundaries.
// Timer0 scheduling/PWM are intentionally isolated; --capture covers those.
void render_logical(char** args, bool loop) {
    char* firmware_args[]{args[0],args[2],args[3],args[4]};
    harness h(firmware_args,true,0);
    std::ifstream input(args[5],std::ios::binary);
    require(bool(input),"logical song unavailable");
    std::vector<uint8_t> song((std::istreambuf_iterator<char>(input)),{});
    unsigned selected=std::stoul(args[8]);
    require(selected<=1,"logical rate must be 0 or 1");
    unsigned samples=std::stoul(args[7]);
    require(samples && samples<=1000000,"logical sample count must be 1..1000000");
    h.command(13,selected);
    h.command(5,128);
    h.command(14,unsigned(loop));
    h.play(song,0x20000,false,0);
    for(unsigned ch=0;ch<3;++ch) h.word(phases+2*ch,0);
    h.word(noise,1);
    std::ofstream out(args[6],std::ios::binary);
    require(bool(out),"cannot create logical PCM");
    unsigned previous=0;
    for(unsigned n=0;n<samples;++n) {
        // n / rate / .004, kept rational at both supported rates.
        unsigned ticks=unsigned(uint64_t(n)* (selected ? 2 : 4)/125);
        if(ticks>previous) { h.elapsed(ticks-previous); previous=ticks; }
        h.synth_sample();
        out.put(char(h.c().data[held_sample]));
    }
    require(bool(out),"logical PCM write failed");
    std::cout<<args[6]<<": "<<samples<<" logical samples\n";
}
void decimal_division(char** args) {
    harness h(args);
    for(unsigned remainder=0;remainder<10;++remainder) {
        for(unsigned byte=0;byte<256;++byte) {
            unsigned dividend=256*remainder+byte;
            h.c().data[24]=uint8_t(remainder); h.c().data[25]=uint8_t(byte);
            unsigned t=(byte&1)<<6;
            h.c().data[reg::addr::SREG]=uint8_t(t);
            h.c().prev_sreg=uint8_t(t);
            auto sp=h.c().sp();
            h.routine("format_divide_byte_by_10");
            require(h.c().data[24]==dividend%10 && h.c().data[25]==dividend/10,
                "decimal byte division quotient/remainder wrong");
            require((h.c().data[reg::addr::SREG]&64)==t,"decimal division changed T");
            require(h.c().sp()==sp,"decimal division leaked native stack");
        }
    }
    constexpr unsigned integer_value=private_end+58;
    for(uint32_t value : {0u,9u,10u,255u,256u,65535u,65536u,0x7fffffffu,0x80000000u,0xffffffffu}) {
        h.c().data[20]=4; // active byte count for the shared SRAM divider
        for(unsigned i=0;i<4;++i) h.c().data[integer_value+i]=uint8_t(value>>(8*i));
        h.routine("format_divide_integer_by_10");
        uint32_t quotient=h.word(integer_value)|(uint32_t(h.word(integer_value+2))<<16);
        require(quotient==value/10 && h.c().data[24]==value%10,"decimal u32 division wrong");
    }
    std::cout<<"decimal division: 2560 byte pairs and 10 u32 boundaries passed\n";
}

void exported_large_asset(char** args, bool full=true) {
    harness h(args,false);
    h.c().st(reg::addr::TIMSK0,0); h.c().st(reg::addr::TCCR0B,0);
    h.until([&]{return h.boundary() && h.c().data[music+5]==1 && h.c().data[music+6]==1;});
    h.elapsed(1);
    require(h.note_index(0)==36 && h.amplitude(0)==24,"large C/C++ export did not start at its declared pointer");
    if(!full) {
        auto cursor=h.word(music)|(uint32_t(h.c().data[music+2])<<16);
        h.elapsed(16);
        auto next=h.word(music)|(uint32_t(h.c().data[music+2])<<16);
        require(next>=cursor+16*4 && h.note_index(0)==36 && h.amplitude(0)==24 && h.c().data[music+5]==1,
            "large C++ export smoke did not advance through 16 events");
        std::cout<<"large exported C++ asset smoke: start and 16 subsequent attacks passed\n";
        return;
    }
    unsigned remaining=21999;
    while(remaining) {
        auto elapsed=std::min(remaining,255u);
        h.elapsed(elapsed); remaining-=elapsed;
        require(h.c().data[music+5]==1,"large exported asset ended before its final record");
    }
    h.elapsed(1);
    require(h.c().data[music+5]==0 && h.amplitude(0)==255,"large exported asset did not reach End beyond 64 KB");
    std::cout<<"large exported C asset: all 22000 attacks and terminal record beyond 64 KB passed\n";
}
void cset(char** args) {
    harness h(args);
    unsigned valid=0, invalid=0;
    auto check=[&](uint32_t pc,unsigned secondary,unsigned flags) {
        h.quiet();
        h.asset(pc,{0xf8,uint8_t(secondary),0x00});
        for(unsigned r=0;r<8;++r) h.word(8+2*r,uint16_t(0xa531+r*0x127));
        h.word(28,0x9f0);
        h.word(4,uint16_t(pc)); h.c().data[6]=uint8_t(pc>>16);
        h.c().data[reg::addr::GPIOR0]=uint8_t(flags);
        h.c().data[reg::addr::SREG]=uint8_t(flags^0x42);
        h.c().prev_sreg=h.c().data[reg::addr::SREG];
        h.c().pc=uint16_t(h.sym("seek_and_dispatch_func")); h.tick();
        h.until([&]{return h.boundary();});
        auto regs=h.c().data; auto sp=h.c().sp();
        auto begin=h.c().cycle_count;
        h.tick();
        bool implemented=secondary<0x30;
        h.until([&]{return implemented?h.boundary():
            h.c().pc==h.sym("invalid_secondary_instruction_func");},200);
        unsigned destination=secondary&7;
        unsigned condition=secondary>>3;
        unsigned bit=condition<2?1:condition<4?0:4;
        unsigned result=((flags>>bit)&1)^(condition&1);
        for(unsigned r=0;r<8;++r) {
            auto expected=implemented && r==destination?result:
                unsigned(regs[8+2*r]|regs[9+2*r]<<8);
            require(h.word(8+2*r)==expected,"CSET result or register preservation wrong");
        }
        require(h.c().data[2]==regs[2] && h.c().data[3]==regs[3] &&
            h.c().data[7]==regs[7],"CSET changed immutable constants");
        require(h.word(28)==0x9f0 && h.c().sp()==sp,"CSET changed guest/native SP");
        require(h.c().data[reg::addr::GPIOR0]==flags,"CSET changed architectural flags");
        require(std::equal(regs.begin()+0x100,regs.end(),h.c().data.begin()+0x100),
            "CSET changed SRAM");
        auto next_pc=(pc+(implemented?2:1))&0xffffff;
        require((h.word(4)|(uint32_t(h.c().data[6])<<16))==next_pc,
            "CSET PC increment/carry wrong");
        if(implemented) {
            require(h.c().pc==h.sym("primary_table"),"CSET fetched wrong following opcode");
            require(h.c().cycle_count-begin==41,"CSET latency is not constant 41 cycles");
            ++valid;
        } else ++invalid;
    };
    for(unsigned condition=0;condition<6;++condition) for(unsigned flags=0;flags<256;++flags) {
        unsigned destination=(flags+condition)&7;
        check(0x7000,(condition<<3)|destination,flags);
    }
    for(unsigned secondary=0;secondary<0x30;++secondary)
        for(uint32_t pc : {0x7000u,0x70ffu,0xffffu,0xfffffeu})
            for(unsigned flags : {0u,1u,2u,16u,255u}) check(pc,secondary,flags);
    for(unsigned secondary=0x30;secondary<256;++secondary)
        for(unsigned flags : {0u,255u}) check(0x7000,secondary,flags);
    for(unsigned secondary : {0x30u,0x31u,0x3fu,0x40u,0x7fu,0x80u,0xfeu,0xffu})
        for(uint32_t pc : {0x70ffu,0xffffu,0xfffffeu})
            for(unsigned flags : {0u,255u}) check(pc,secondary,flags);
    std::cout<<"CSET: "<<valid<<" condition/rotating-register/flag and boundary cases at 41 cycles; "
        <<invalid<<" invalid-encoding cases passed\n";
}
void retired_math(char** args) {
    harness h(args);
    for(auto name : {"sqrtf","sinf","cosf","atan2f","tanf","expf","logf",
                     "log2f","log10f","powf","hypotf","fmodf"})
        require(!h.symbols.count(name),"native math implementation remains");
    std::vector<std::array<uint8_t,2>> encodings;
    for(unsigned id=4;id<=14;++id) encodings.push_back({0xd7,uint8_t(id)});
    for(unsigned id=0x40;id<=0x5f;++id) encodings.push_back({0xff,uint8_t(id)});
    for(unsigned id=0x68;id<=0x7b;++id) encodings.push_back({0xff,uint8_t(id)});
    auto trap=h.sym("invalid_secondary_instruction_func");
    for(auto bytes : encodings) {
        h.quiet(); h.asset(0x7000,{bytes[0],bytes[1],0x00});
        h.word(4,0x7000); h.c().data[6]=0;
        auto regs=h.c().data; auto sp=h.c().sp();
        h.c().pc=uint16_t(h.sym("seek_and_dispatch_func")); h.tick();
        h.until([&]{return h.c().pc==trap;},1000);
        h.until([&]{return h.c().pc==h.sym("trap_terminal_loop");},1000);
        require(h.c().pc==h.sym("trap_terminal_loop"),"retired math encoding escaped trap");
        for(unsigned r=8;r<24;++r)
            require(h.c().data[r]==regs[r],"retired math changed guest register");
        require(h.c().sp()==sp,"retired math changed native stack");
    }
    std::cout<<"retired math: "<<encodings.size()<<" encodings trapped\n";
}
void format_fields(char** args) {
    harness h(args);
    std::cout<<"startup to first opcode: "<<h.boot_cycles<<" cycles\n";
    unsigned cases=0, minsp=0xaff;
    auto check=[&](std::string const& format, unsigned width, unsigned precision,
                   bool has_precision, bool program) {
        h.quiet();
        h.asset(0x7000,{0xd7,uint8_t(program?0x30:0x2f),0x00});
        std::vector<uint8_t> bytes(format.begin(),format.end()); bytes.push_back(0);
        if(program) h.asset(0x20000,bytes);
        else std::copy(bytes.begin(),bytes.end(),h.c().data.begin()+0x300);
        h.word(12,0x400); h.word(0x400,7); // va_list contains one int.
        h.word(16,0x100); h.word(18,32);
        h.word(20,program?0:0x300); h.word(22,program?2:0);
        h.word(4,0x7000); h.c().data[6]=0;
        h.c().data[reg::addr::GPIOR0]=5;
        h.c().pc=uint16_t(h.sym("seek_and_dispatch_func")); h.tick();
        h.until([&]{return h.boundary();});
        auto regs=h.c().data; auto sp=h.c().sp(); auto start=h.c().cycle_count;
        h.tick();
        h.until([&]{
            minsp=std::min(minsp,unsigned(h.c().sp()));
            return h.c().pc==h.sym("format_conversion_integer");
        });
        require(h.word(12)==width && h.word(14)==precision,"format field parse/saturation wrong");
        h.until([&]{
            minsp=std::min(minsp,unsigned(h.c().sp()));
            return h.boundary();
        });
        auto cycles=h.c().cycle_count-start;
        auto digits=has_precision?std::max(1u,precision):1u;
        auto count=std::max(width,digits);
        require(h.word(16)==(count>32767?0xffff:count),"format field count wrong");
        for(unsigned i=0;i<std::min(31u,count);++i) {
            auto expected=i<count-digits?' ':i<count-1?'0':'7';
            require(h.c().data[0x100+i]==expected,"format field padding/digits wrong");
        }
        require(h.c().data[0x100+std::min(31u,count)]==0,"format field missing terminator");
        for(unsigned i=8;i<24;++i) if(i!=16 && i!=17)
            require(h.c().data[i]==regs[i],"format field changed guest register");
        require(h.word(28)==uint16_t(regs[28]|regs[29]<<8),"format field changed guest SP");
        require(h.c().data[reg::addr::GPIOR0]==5,"format field changed guest flags");
        require(h.c().sp()==sp,"format field leaked native stack");
        if(format=="%d" || format=="%12.5d" || format=="%65536d" || format=="%.65536d")
            std::cout<<"format "<<(program?"program ":"RAM ")<<format<<": "<<cycles<<" cycles\n";
        ++cases;
    };
    for(bool program : {false,true}) {
        check("%d",0,0,false,program);
        for(auto digits : {"0","1","9","12","6553","65534","65535","65536",
                            "655350","99999999999999999999"}) {
            unsigned value=0;
            for(auto p=digits;*p;++p) value=std::min(65535u,value*10+unsigned(*p-'0'));
            check(std::string("%")+digits+"d",value,0,false,program);
            check(std::string("%.")+digits+"d",0,value,true,program);
        }
        check("%12.5d",12,5,true,program);
        check("%00012.00005d",12,5,true,program);
    }

    auto run_sys=[&](uint8_t service) {
        h.quiet();
        h.asset(0x7000,{0xd7,service,0x00});
        h.word(4,0x7000); h.c().data[6]=0;
        h.c().pc=uint16_t(h.sym("seek_and_dispatch_func")); h.tick();
        h.until([&]{return h.boundary();});
        auto sp=h.c().sp();
        h.tick();
        h.until([&]{
            minsp=std::min(minsp,unsigned(h.c().sp()));
            return h.boundary();
        },8000000);
        require(h.c().sp()==sp,"program string fixture leaked native stack");
    };
    constexpr uint32_t string_address=0x20000, font_address=0x31000;
    constexpr unsigned length=65536+12;
    std::vector<uint8_t> source(length+1,'x');
    source.front()=source[length-1]='A';
    source.back()=0;
    h.asset(string_address,source);
    // Only A has a glyph. Its 1-by-8 bitmap lights the first and last pixels.
    h.asset(font_address,{8,'A',1, 8,0,1,0,7,0,2, 0x81});
    h.word(16,uint16_t(font_address)); h.word(18,uint16_t(font_address>>16));
    run_sys(0x31); // SET_TEXT_FONT

    h.word(12,0x400);
    h.word(0x400,uint16_t(string_address)); h.c().data[0x402]=uint8_t(string_address>>16);
    h.word(0x403,0x410); // %n pointer follows the packed 24-bit %S pointer.
    auto set_format=[&](std::string const& format) {
        std::copy_n(format.c_str(),format.size()+1,h.c().data.begin()+0x300);
        h.word(20,0x300);
    };
    set_format("%65535S%n");
    h.word(16,3); h.word(18,8);
    std::fill_n(h.c().data.begin()+0x583,3,0);
    run_sys(0x35); // DRAW_TEXTFV
    require(h.word(16)==7 && h.word(18)==8,"long %S did not advance for both glyphs");
    require(h.c().data[0x583]==0x81 && h.c().data[0x585]==0x81,"long %S did not draw both glyphs");

    h.word(16,0x100); h.word(18,4);
    h.word(0x410,0xffff);
    run_sys(0x2f); // VSNPRINTF
    require(h.word(16)==0xffff,"long %S did not report sticky count overflow");
    require(h.word(0x410)==uint16_t(length),"%n did not receive the low 16 bits of the long %S count");
    require(h.c().data[0x100]=='A' && h.c().data[0x101]=='x' &&
        h.c().data[0x102]=='x' && h.c().data[0x103]==0,"bounded long %S wrote the wrong prefix");

    set_format("%.65535S");
    h.c().serial_bytes.clear();
    run_sys(0x3d); // DEBUG_PRINTFV
    auto const& output=h.c().serial_bytes;
    require(output.size()==65535 && std::equal(output.begin(),output.end(),source.begin()),
        "long %S debug output exceeded its precision or changed bytes");

    // Exercise empty draws with cached assets, including a previously active font.
    h.word(16,0); h.word(18,0);
    run_sys(0x31); // Clear the font.
    h.asset(0x32000,{1,8,0xff});
    h.word(16,0x2000); h.word(18,3);
    run_sys(0x22); // SET_SPRITE
    constexpr unsigned empty_draw_pc=0x4fffe, text_address=0x32100;
    h.asset(text_address,{'A','%','n',0});
    set_format("A%n");
    h.word(0x400,0x410); h.word(0x410,0x1234);
    h.c().data[0x350]=0; // Tile map: one drawable frame.
    std::fill_n(h.c().data.begin()+0x500,0x400,0x5a);
    auto empty_draw=[&](uint8_t service, uint16_t arg, uint16_t arg_hi) {
        h.quiet();
        h.asset(empty_draw_pc,{0xd7,service,0xc0,0xa5,0x00});
        h.word(4,uint16_t(empty_draw_pc)); h.c().data[6]=uint8_t(empty_draw_pc>>16);
        h.word(8,0); h.word(12,service==0x3e ? 1 : 0x400);
        h.word(16,3); h.word(18,8);
        h.word(20,arg); h.word(22,arg_hi);
        h.word(28,0x9ce);
        h.c().data[reg::addr::GPIOR0]=5;
        h.c().pc=uint16_t(h.sym("seek_and_dispatch_func")); h.tick();
        h.until([&]{return h.boundary();});
        auto regs=h.c().data; auto sp=h.c().sp(); auto start=h.c().cycle_count;
        h.tick();
        h.until([&]{return h.boundary();});
        auto cycles=h.c().cycle_count-start;
        require(std::equal(regs.begin()+8,regs.begin()+24,h.c().data.begin()+8),
            "empty draw changed guest registers or the text cursor");
        require(h.word(28)==0x9ce && h.c().sp()==sp && h.c().data[reg::addr::GPIOR0]==5,
            "empty draw changed guest flags or stack state");
        require(std::equal(regs.begin()+0x500,regs.begin()+0x900,h.c().data.begin()+0x500),
            "empty draw changed the framebuffer");
        require(h.word(0x410)==0x1234,"text draw without a font executed %n");
        require(h.word(4)==0 && h.c().data[6]==5,"empty draw resumed at the wrong guest PC");
        h.tick();
        h.until([&]{return h.boundary();});
        require(h.word(16)==0xa5,"empty draw lost the following instruction or its operand");
        return cycles;
    };
    for(uint16_t dims : {0x0100,0x0001,0x0000}) {
        auto cycles=empty_draw(0x3e,0x350,dims);
        std::cout<<"empty tilemap ("<<(dims&0xff)<<" columns, "<<(dims>>8)<<" rows): "<<cycles<<" cycles\n";
    }
    constexpr std::array text_services{"draw_text","draw_text_P","draw_textfv","draw_textfv_P"};
    for(uint8_t service=0x33; service<0x33+text_services.size(); ++service) {
        auto program=service==0x34 || service==0x36;
        auto cycles=empty_draw(service,program ? uint16_t(text_address) : 0x300,
            program ? uint16_t(text_address>>16)|0xa500 : 0);
        std::cout<<text_services[service-0x33]<<" without a font: "<<cycles<<" cycles\n";
    }

    require(minsp>=scratch_end,"format field native stack collided with private workspace");
    std::cout<<"format fields: "<<cases<<" RAM/program width/precision cases passed; native stack "
        <<0xb00-minsp<<" bytes\nlong program strings: text, buffer, and debug cases passed\n";
}
void sys_bounds(char** args) {
    harness h(args);
    auto table=h.sym("sys_dispatch_table"), trap=h.sym("invalid_secondary_instruction_func");
    auto services=h.sym("sys_dispatch_table_end")-table;
    require(services==0x40,"SYS table has wrong size");
    for(unsigned id=0;id<256;++id) {
        h.c().data[24]=uint8_t(id); h.word(30,uint16_t(table));
        auto flags=h.c().data[reg::addr::GPIOR0]; auto sp=h.c().sp();
        auto regs=h.c().data;
        h.c().pc=uint16_t(h.sym("sys_dispatch_func"));
        h.until([&]{return h.c().pc==(id<services?table+id:trap);},32);
        for(unsigned r=2;r<24;++r) require(h.c().data[r]==regs[r],"SYS guard changed guest register");
        require(h.c().data[reg::addr::GPIOR0]==flags,"SYS guard changed guest flags");
        require(h.c().sp()==sp,"SYS guard changed native stack");
    }
    std::cout<<"SYS dispatch: all "<<services<<" table entries and "<<256-services<<" out-of-range IDs passed\n";
}
void float_precision(char** args) {
    harness h(args);
    constexpr unsigned value_address=private_end+58;
    unsigned cases=0;
    for(unsigned precision=0;precision<8;++precision) {
        for(uint32_t bits : {0u,1u,0x38d1b469u,0x3f800000u,0x3fc00000u,0x7f7fffffu}) {
            for(unsigned t : {0u,64u}) {
                for(unsigned i=0;i<4;++i) h.c().data[value_address+i]=uint8_t(bits>>(8*i));
                h.c().data[24]=uint8_t(precision); h.c().data[25]=uint8_t(t?60:0);
                h.c().data[18]=0xa5;
                h.c().data[reg::addr::SREG]=uint8_t(t); h.c().prev_sreg=uint8_t(t);
                auto regs=h.c().data; auto sp=h.c().sp();
                h.routine("format_float_call_decimal_engine");
                require(h.c().data[24]==precision,"float engine lost bounded precision");
                for(unsigned r : {14u,15u,17u,18u,28u,29u})
                    require(h.c().data[r]==regs[r],"float engine corrupted formatter state");
                require((h.c().data[reg::addr::SREG]&64)==t,"float engine changed T");
                require(h.c().sp()==sp,"float engine leaked native stack");
                ++cases;
            }
        }
    }
    std::cout<<"float precision: "<<cases<<" precision/value/flag cases passed\n";
}
void hex_fraction(char** args) {
    harness h(args);
    constexpr unsigned digits=private_end+21, conversion=private_end+51, value=private_end+58;
    unsigned cases=0;
    uint64_t minimum=10000, maximum=0;
    auto check=[&](uint32_t significand) {
        for(bool upper : {false,true}) for(unsigned t : {0u,64u}) {
            std::fill_n(h.c().data.begin()+digits-1,8,0xcc);
            for(unsigned i=0;i<4;++i) h.c().data[value+i]=uint8_t(significand>>(8*i));
            h.c().data[conversion]=upper?'A':'a';
            h.c().data[reg::addr::SREG]=uint8_t(t); h.c().prev_sreg=uint8_t(t);
            auto regs=h.c().data; auto sp=h.c().sp();
            auto cycles=h.routine("format_float_hex_generate_six");
            minimum=std::min(minimum,cycles); maximum=std::max(maximum,cycles);
            std::ostringstream expected;
            if(upper) expected<<std::uppercase;
            expected<<std::hex<<std::setw(6)<<std::setfill('0')<<((significand&0x7fffff)<<1);
            auto text=expected.str();
            require(std::equal(text.begin(),text.end(),h.c().data.begin()+digits),
                "hexadecimal fraction digits wrong");
            require(h.c().data[digits-1]==0xcc && h.c().data[digits+6]==0xcc,
                "hexadecimal fraction overwrote adjacent workspace");
            require(std::equal(regs.begin()+value,regs.begin()+value+4,h.c().data.begin()+value),
                "hexadecimal fraction changed source significand");
            for(unsigned r=2;r<20;++r)
                require(h.c().data[r]==regs[r],"hexadecimal fraction corrupted formatter state");
            for(unsigned r : {27u,28u,29u})
                require(h.c().data[r]==regs[r],"hexadecimal fraction corrupted preserved pointer");
            require((h.c().data[reg::addr::SREG]&64)==t,"hexadecimal fraction changed T");
            require(h.c().sp()==sp,"hexadecimal fraction leaked native stack");
            ++cases;
        }
    };
    for(unsigned byte=0;byte<3;++byte) for(unsigned pattern=0;pattern<256;++pattern) {
        unsigned shift=byte*8;
        check((0x95a56bu&~(0xffu<<shift))|(pattern<<shift));
    }
    uint32_t random=0x78a5c123;
    for(unsigned i=0;i<1024;++i) {
        random=random*1664525u+1013904223u;
        check(random&0xffffff);
    }
    for(uint32_t significand : {0u,0x7fffffu,0x800000u,0xffffffu,0x800001u,0xc00000u})
        check(significand);
    std::cout<<"hexadecimal fraction: "<<cases<<" byte-pattern/random/case/T checks passed; "
        <<minimum<<".."<<maximum<<" cycles\n";
}
// Check the final byte of each pair loop and both directions of overlap.
// The expected source always comes from a snapshot, even for memmove.
void ram_copy_and_fill(char** args) {
    harness h(args);
    constexpr unsigned base=0x100, end=0x900, src=0x300;
    constexpr uint8_t copy=0x0f, fill=0x11, move=0x12;
    auto& ram=h.c().data;
    auto check=[&](uint8_t service,unsigned dst,unsigned n) {
        h.quiet();
        h.asset(0x7000,{0xd7,service,0});
        h.word(4,0x7000);
        ram[6]=0;
        h.c().pc=uint16_t(h.sym("seek_and_dispatch_func"));
        h.tick();
        h.until([&]{return h.boundary();});
        for(unsigned i=base;i<end;++i) ram[i]=uint8_t(i*37+(i>>8));
        h.word(16,dst);
        h.word(18,service==fill ? 0xb65a : src);
        h.word(20,n);
        ram[reg::addr::GPIOR0]=5;
        auto expected=ram;
        if(service==fill) std::fill_n(expected.begin()+dst,n,0x5a);
        else std::copy_n(ram.begin()+src,n,expected.begin()+dst);
        h.tick();
        h.until([&]{return h.boundary();});
        auto mismatch=std::mismatch(expected.begin()+base,expected.begin()+end,ram.begin()+base);
        if(mismatch.first!=expected.begin()+end) {
            std::ostringstream msg;
            msg<<"RAM SYS "<<unsigned(service)<<" dst="<<dst<<" n="<<n
               <<" differs at "<<mismatch.first-expected.begin();
            throw std::runtime_error(msg.str());
        }
        require(std::equal(expected.begin()+8,expected.begin()+24,ram.begin()+8) &&
            ram[reg::addr::GPIOR0]==5,"RAM copy or fill changed registers or flags");
    };
    for(unsigned n : {0u,1u,2u,3u,4u,5u,254u,255u,256u,257u,511u,512u,513u}) {
        check(copy,0x600,n);
        check(fill,0x600,n);
        for(unsigned dst : {src-1,src,src+1,src+2,src+n,0x600u}) check(move,dst,n);
    }
}

// Runs one flash-string SYS from a fresh harness. The copy engine returns through
// fx_copy_image_string_return, so that PC gets the chip-select rule that tick()
// applies at the seek entry: the final transfer must complete before the seek.
template<class Check> void flash_string_service(char** args,unsigned service,std::vector<uint8_t> const& text,unsigned dst,unsigned n,Check check) {
    constexpr uint32_t code=0x320, src=0x300;
    harness h(args);
    h.asset(src,text);
    h.asset(code,{0xd7,uint8_t(service),0x00});
    h.word(4,uint16_t(code)); h.c().data[6]=uint8_t(code>>16);
    h.c().pc=uint16_t(h.sym("seek_and_dispatch_func")); h.tick();
    h.until([&]{return h.boundary();});
    h.word(16,uint16_t(dst)); h.word(18,uint16_t(n));
    h.word(20,uint16_t(src)); h.c().data[22]=uint8_t(src>>16);
    auto const copy_return=uint16_t(h.sym("fx_copy_image_string_return"));
    bool released_early=false;
    h.tick();
    h.until([&]{
        if(h.c().pc==copy_return && h.c().spi_busy && h.c().spi_transmit_zero_cycle>h.c().cycle_count)
            released_early=true;
        return h.boundary();
    });
    require(!released_early,"flash string copy released chip select before its final transfer completed");
    check(h);
}
void flash_copy_exits(char** args) {
    constexpr unsigned dest=0xa40;
    flash_string_service(args,0x16,{'A','B','C',0},dest,8,[&](harness& h){
        constexpr uint8_t padded[8]={'A','B','C',0,0,0,0,0};
        for(unsigned i=0;i<8;++i) require(h.c().data[dest+i]==padded[i],"strncpy_P copied the wrong bytes at the NUL exit");
    });
    flash_string_service(args,0x16,{'A','B','C',0},dest+8,2,[&](harness& h){
        require(h.c().data[dest+8]=='A' && h.c().data[dest+9]=='B',"strncpy_P copied the wrong bytes at the count exit");
    });
    std::cout<<"flash string copy exits: NUL and count exits keep chip select until completion\n";
}
void flash_strlen_exits(char** args) {
    flash_string_service(args,0x15,{'A','B','C',0},0,0,[](harness& h){
        require(h.word(16)==3,"strlen_P returned the wrong length for a flash string");
    });
    flash_string_service(args,0x15,{0},0,0,[](harness& h){
        require(h.word(16)==0,"strlen_P returned the wrong length for an empty flash string");
    });
    std::cout<<"flash string strlen exits: NUL exits keep chip select until completion\n";
}
void audio_continuation(char** args) {
    harness h(args);
    for(unsigned command : {5u,9u,15u}) {
        h.quiet();
        // The service byte is at the end of a 64 KiB page. If the seek
        // replays 0x38 it executes CMP r6,r4, clobbering the saved flags.
        h.asset(0x4fffe,{0xd7,0x38,0xc0,0xa5,0x00});
        h.word(4,0xfffe); h.c().data[6]=4;
        h.c().pc=uint16_t(h.sym("seek_and_dispatch_func")); h.tick();
        h.until([&]{return h.boundary();});
        h.word(16,128); h.word(20,1); h.word(22,command);
        h.c().data[reg::addr::GPIOR0]=0x12;
        auto sp=h.c().sp();
        h.tick();
        h.until([&]{return h.boundary();});
        require(h.word(4)==0 && h.c().data[6]==5,"SYS audio resumed at the wrong guest PC");
        require(h.c().sp()==sp && h.c().data[reg::addr::GPIOR0]==0x12,
                "SYS audio changed the native stack or guest flags");
        h.tick();
        h.until([&]{return h.boundary();});
        require(h.word(16)==0xa5,"SYS audio lost the following instruction");
    }
}
void core_isa(char** args) {
    audio_continuation(args);
    decimal_division(args); cset(args); retired_math(args); format_fields(args);
    sys_bounds(args); float_precision(args); hex_fraction(args);
    phase_alignment(args); idle_continuation(args); idle_sleep_race(args);
    ram_copy_and_fill(args); flash_copy_exits(args); flash_strlen_exits(args);
}
void core_audio(char** args) {
    harness h(args); sequence(h); synthesis(h); sentinels(h); rates(h);
    shared_gain(h); isr_bounds(h); handoff(h); automatic(h);
    std::cout<<"audio SRAM: 101 persistent bytes; native stack space: "<<0xb00-scratch_end<<" bytes\n";
    std::cout<<h.cases<<" native audio cases passed\n"
        <<"Timer1 including entry/vector: "<<h.isrmin<<".."<<h.isrmax<<" cycles; CPU "
        <<100.*h.isrmax/2048<<"%\nobserved idle service gap: "<<h.latencymax/16000.<<" ms\n";
}
// Tone mode: SYS 0x38 commands 17..20, driven by the 4 ms service with Timer1 off. Speaker
// pins are timed with the CPU parked, so only the timers move them.
constexpr unsigned tones_voice[3]={notes,notes+11,update_controls}, tones_mode=duty_spare;
constexpr unsigned tone_end=0x8000, tone_repeat=0x8001, tone_loud=0x8000;

void tones(char** args) {
    harness h(args);
    auto& c=h.c();
    auto sequence=[&](uint32_t at, std::initializer_list<unsigned> values) {
        std::vector<uint8_t> bytes;
        for(auto v : values) { bytes.push_back(uint8_t(v)); bytes.push_back(uint8_t(v>>8)); }
        h.asset(at,bytes);
    };
    auto play=[&](unsigned voice, uint32_t at) { h.command(20,at,voice); };
    auto wait=[&](unsigned voice) { return h.word(tones_voice[voice]+6); };
    auto status=[&](unsigned voice) { return c.data[tones_voice[voice]+8]; };
    auto period=[&](unsigned voice) { return h.word(tones_voice[voice]+9); };
    // Cycles of the next `count` level changes of one speaker pin.
    auto edges=[&](unsigned bit, unsigned count, uint64_t limit) {
        std::vector<uint64_t> result;
        auto resume=c.pc; auto flags=c.data[reg::addr::SREG], previous=c.prev_sreg;
        c.pc=uint16_t(h.sym("default_isr"));
        c.data[reg::addr::SREG]&=0x7f; c.prev_sreg&=0x7f;
        auto start=c.cycle_count; unsigned level=c.data[reg::addr::PINC]&bit;
        while(result.size()<count && c.cycle_count-start<limit) {
            h.tick();
            unsigned now=c.data[reg::addr::PINC]&bit;
            if(now!=level) { result.push_back(c.cycle_count-start); level=now; }
        }
        c.pc=resume; c.data[reg::addr::SREG]=flags; c.prev_sreg=previous;
        return result;
    };
    auto near=[](uint64_t value, uint64_t expected, uint64_t slack) {
        return value+slack>=expected && value<=expected+slack;
    };
    // A full output cycle of period_us microseconds; Timer4 resolves one part in 512.
    auto check_wave=[&](unsigned bit, unsigned period_us) {
        auto t=edges(bit,6,16ull*period_us*6+100000);
        require(t.size()==6,"speaker pin did not toggle");
        for(unsigned i=3;i<6;++i)
            require(near(t[i]-t[i-2],16ull*period_us,16ull*period_us/400+4),"wrong tone frequency");
        ++h.cases;
    };
    auto silent=[&] {
        require(edges(0xc0,1,600000).empty(),"silent tone output toggled");
        ++h.cases;
    };

    // Melody alone, on PC7 through Timer4, using the legacy flash command.
    sequence(0x20000,{1000,0});
    h.command(17,0x20000,0);
    require(c.data[tones_mode]==1 && c.data[reg::addr::TIMSK1]==0 && c.data[reg::addr::TCCR1B]==0,
        "tone mode left the synthesis timer running");
    require(c.data[reg::addr::TCCR4A]==0x82 && c.data[reg::addr::TCCR3A]==0 && status(0)==2,
        "melody did not take Timer4 alone");
    check_wave(0x80,1000);
    // Every prescaler the 31 Hz to 31 kHz range needs.
    for(unsigned us : {32u,100u,955u,1024u,1025u,2273u,4096u,8000u,16000u,30578u,32767u}) {
        sequence(0x20100,{us,0});
        play(0,0x20100);
        edges(0x80,2,16ull*us*4+100000); // the running period finishes before a new TOP applies
        check_wave(0x80,us);
    }

    // High volume drives the two pins in antiphase.
    sequence(0x20200,{2000|tone_loud,0});
    play(0,0x20200);
    require(c.data[reg::addr::TCCR4A]==0x42,"high volume did not select the complementary output");
    edges(0x80,2,200000);
    for(unsigned i=0;i<64;++i) {
        edges(0x80,1,100000);
        auto pins=c.data[reg::addr::PINC]&0xc0;
        require(pins==0x80 || pins==0x40,"high-volume pins were not in antiphase");
    }
    ++h.cases;

    // Two voices: independent frequencies, and no antiphase drive.
    sequence(0x20300,{1516,0});
    play(1,0x20300);
    require(c.data[reg::addr::TCCR4A]==0x82 && c.data[reg::addr::TCCR3A]==0x43 &&
        c.data[reg::addr::TCCR3B]==0x1a,"harmony did not take Timer3");
    edges(0xc0,4,200000);
    check_wave(0x40,1516);
    check_wave(0x80,2000);

    // A timer that was silent starts its next note without first wrapping its counter.
    auto restart=[&](unsigned voice, unsigned bit) {
        sequence(0x20400,{30000,0});
        sequence(0x20500,{100,0});
        h.command(18,7);
        play(voice,0x20400);
        edges(bit,3,1500000);
        edges(bit,1,200000); // stop well into a period
        h.command(18,1u<<voice);
        play(voice,0x20500);
        auto t=edges(bit,1,1500000);
        require(t.size()==1 && t[0]<=16*100+64,"restarted note was delayed");
        ++h.cases;
    };
    restart(1,0x40);
    restart(0,0x80);
    // A rest stops the timer the same way.
    h.command(18,7);
    sequence(0x20600,{30000,20,0,8,100,0});
    play(0,0x20600);
    edges(0x80,2,600000);
    h.elapsed(5);
    silent();
    require(status(0)==1 && period(0)==0,"rest did not silence the voice");
    h.elapsed(2);
    {
        auto t=edges(0x80,1,1500000);
        require(t.size()==1 && t[0]<=16*100+64,"note after a rest was delayed");
    }
    // The sequence position and remainder are exact however the ticks arrive: overshoot carries.
    h.command(18,7);
    sequence(0x21000,{1000,7,2000,13,3000,10,tone_repeat});
    const std::array<unsigned,3> lengths{7,13,10}, pitches{1000,2000,3000};
    play(0,0x21000);
    play(1,0x21000);
    unsigned elapsed_ms=0;
    for(unsigned ticks : {1u,1u,2u,1u,5u,1u,3u,17u,1u,64u,255u,2u,100u}) {
        h.elapsed(ticks);
        elapsed_ms+=4*ticks;
        unsigned at=elapsed_ms%30, note=0;
        while(at>=lengths[note]) at-=lengths[note++];
        for(unsigned voice=0;voice<2;++voice)
            require(period(voice)==pitches[note] && wait(voice)==lengths[note]-at && status(voice)==1,
                "sequence drifted");
        require(unsigned(c.data[reg::addr::OCR3AL] | c.data[reg::addr::OCR3AH]<<8)==pitches[note]-1,
            "Timer3 missed a sequence step");
        ++h.cases;
    }

    // Long durations, END, and the effect voice over the melody.
    h.command(18,7);
    sequence(0x22000,{1000,65535,tone_end});
    sequence(0x22100,{500,9,tone_end});
    play(0,0x22000);
    play(2,0x22100);
    require(period(0)==1000 && period(2)==500,"effect or melody did not start");
    check_wave(0x80,500);
    h.elapsed(3);
    require(status(2)==0 && status(0)==1 && wait(0)==65535-12,"effect did not end over the melody");
    edges(0x80,2,100000);
    check_wave(0x80,1000);
    for(unsigned i=0;i<65;++i) h.elapsed(255); // past 65535 ms
    require(status(0)==0 && period(0)==0 && c.data[reg::addr::TCCR4A]==0,"END did not stop the voice");
    silent();

    // The same source value selects SRAM with command 17 and flash with command 20.
    const std::array<unsigned,5> ram{1200,8,1400,8,tone_repeat};
    for(unsigned i=0;i<ram.size();++i) h.word(0x300+2*i,uint16_t(ram[i]));
    sequence(0x800300,{1500,8,1600,8,tone_repeat});
    auto legacy_cycles=h.command(17,0x800300,1);
    auto flash_cycles=h.command(0xa514,0x800300);
    require(period(1)==1200 && wait(1)==8 && status(1)==0x81,"SRAM sequence did not start");
    require(period(0)==1500 && wait(0)==8 && status(0)==1,"upper flash sequence did not start");
    auto before=c.data;
    auto zero_ticks=h.elapsed(0);
    require(std::equal(before.begin()+pending,before.begin()+private_end,c.data.begin()+pending),
        "zero elapsed changed tone mode state");
    c.data[pending]=2;
    h.command(15,0x800300,2);
    require(!c.data[pending] && c.data[tones_mode]==1 && !status(2),"reserved SYS command disturbed tone mode");
    require(period(1)==1400 && wait(1)==8 && status(1)==0x81,"reserved SYS command did not advance SRAM sequence");
    require(period(0)==1600 && wait(0)==8 && status(0)==1,"reserved SYS command did not advance upper flash sequence");
    h.elapsed(2);
    require(period(1)==1200 && wait(1)==8,"SRAM sequence did not repeat");
    require(period(0)==1500 && wait(0)==8,"upper flash sequence did not repeat");
    std::cout<<"zero-tick tone service: "<<zero_ticks<<" cycles\n"
        <<"audio SYS cycles (legacy SRAM play, upper flash play): "<<legacy_cycles<<", "<<flash_cycles<<'\n';
    ++h.cases;

    // A record spans the 23-bit boundary. The last duration has only its high byte set.
    sequence(0x7ffffd,{600,8,700,256,tone_repeat});
    play(2,0x7ffffd);
    require(period(2)==600 && wait(2)==8,"flash record that spans the boundary did not load");
    h.elapsed(2);
    require(period(2)==700 && wait(2)==256,"flash cursor changed source space at the boundary");
    h.elapsed(64);
    require(period(2)==600 && wait(2)==8 && status(2)==1,"flash sequence did not rewind across the boundary");
    ++h.cases;

    sequence(0x801000,{tone_repeat});
    play(2,0x801000);
    require(status(2)==0 && period(2)==0,"empty flash repeat did not stop the voice");
    h.word(0x300,tone_repeat);
    h.command(17,0x800300,1);
    require(status(1)==0 && period(1)==0,"empty SRAM repeat did not stop the voice");
    ++h.cases;

    // Volume zero mutes without stopping; the volume mode overrides each note's request.
    sequence(0x23000,{1000,0});
    h.command(18,7);
    play(0,0x23000);
    h.command(5,0);
    h.elapsed(1);
    require(status(0)==2 && c.data[reg::addr::TCCR4A]==0,"volume zero did not mute");
    silent();
    h.command(5,1);
    h.elapsed(1);
    require(c.data[reg::addr::TCCR4A]==0x82,"nonzero volume did not restore the tone");
    h.command(19,2);
    h.elapsed(1);
    require(c.data[reg::addr::TCCR4A]==0x42,"always-high volume mode ignored");
    h.command(19,1);
    play(0,0x20200);
    require(c.data[reg::addr::TCCR4A]==0x82,"always-normal volume mode ignored");
    h.command(19,0);
    h.command(5,128);
    ++h.cases;

    // Commands that would disturb the voice records are harmless in tone mode.
    sequence(0x24000,{700,0});
    play(2,0x24000);
    h.command(13,0);
    h.command(11,100);
    h.command(12,100);
    h.command(2);
    h.command(8);
    h.command(6);
    require(c.data[tones_mode]==1 && c.data[rate]==0 && c.data[reg::addr::TIMSK1]==0 &&
        status(2)==2 && period(2)==700,"AVMS command disturbed tone mode");
    h.command(13,1);
    h.command(11,255);
    h.command(12,255);
    h.command(9);
    require(h.word(16)==0,"tone voices leaked into AVMS status");
    ++h.cases;

    // AVMS output takes the timers back, and a later tone takes them again.
    auto synthesis=[&] {
        require(c.data[tones_mode]==0 && c.data[reg::addr::TCCR3A]==0 && c.data[reg::addr::TCCR3B]==0 &&
            c.timer4.ocrNc==255 && c.data[reg::addr::TC4H]==0 && c.data[reg::addr::TCCR4A]==0x42 &&
            c.data[reg::addr::TCCR4B]==1,"synthesis output was not restored");
        ++h.cases;
    };
    h.asset(0x25000,harness::midi_fixture({1, 0,0x11,69,24, 250,0,1}));
    h.command(0,0x25000);
    synthesis();
    require(c.data[music+5]==1,"music did not start after tones");
    play(0,0x23000);
    require(c.data[tones_mode]==1 && c.data[music+5]==0 && c.data[sfx+5]==0 &&
        c.data[reg::addr::TIMSK1]==0,"tone did not stop AVMS playback");
    for(unsigned ch=0;ch<4;++ch)
        require(c.data[controls+3*ch+2]==255,"tone mode left a synthesis voice running");
    h.command(10,(uint32_t(harness::increment(69))<<16)|1,16);
    synthesis();
    h.command(7);
    play(0,0x23000);
    h.command(7);
    require(c.data[tones_mode]==0 && c.data[reg::addr::TCCR3A]==0 && c.data[reg::addr::TCCR4A]==0 &&
        c.data[reg::addr::TIMSK1]==0,"disable did not leave tone mode");
    silent();
    // Stop does nothing outside tone mode.
    h.command(18,7);
    require(c.data[tones_mode]==0,"stop entered tone mode");
    h.command(6);
    synthesis();
    std::cout<<h.cases<<" native tone cases passed\n";
}
void run_suite(std::string const& name,char** args) {
    if(name=="core-isa") core_isa(args);
    else if(name=="core-audio") core_audio(args);
    else if(name=="tones") tones(args);
    else if(name=="demo") {demo(args); demo(args,true);}
    else if(name=="playlist-assets") playlist_assets(args);
    else if(name=="formatter") formatter(args);
    else if(name=="tilemap-stack") tilemap_stack(args);
    else if(name=="export-c") exported_large_asset(args);
    else if(name=="export-cpp") exported_large_asset(args,false);
    else throw std::runtime_error("unknown audio suite: "+name);
}

}
int main(int argc,char** argv) {
    try {
        if(argc>=2 && std::string(argv[1])=="--suite") {
            require(argc==6,"usage: avm_audio_tests --suite name interpreter.hex interpreter.lst guest.bin");
            char* args[]{argv[0],argv[3],argv[4],argv[5]};
            run_suite(argv[2],args); return 0;
        }
        if(argc==5 && std::string(argv[1])=="--mixer-check") {
            harness h(argv+1); shared_gain(h); isr_bounds(h); mixer_profile(h);
            return 0;
        }
        if(argc==5 && std::string(argv[1])=="--audio-check") {
            harness h(argv+1); sequence(h); synthesis(h); sentinels(h); rates(h); shared_gain(h); isr_bounds(h);
            return 0;
        }
        if(argc==5 && std::string(argv[1])=="--stopped-profile") {
            harness h(argv+1);
            auto amplitude=h.symbols.count("audio_noise_begin") ? 255u : 0u;
            for(unsigned selected=0;selected<2;++selected) for(unsigned wave=0;wave<3;++wave) {
                h.command(7); h.command(13,selected);
                for(unsigned ch=0;ch<4;++ch) {
                    h.word(controls+3*ch,0); h.control(ch,amplitude,128,wave);
                    if(ch<3) h.word(phases+2*ch,uint16_t(0xf123+ch));
                }
                std::cout<<"all-stopped rate "<<selected<<", waveform "<<wave<<": "<<h.synth_sample()<<" cycles\n";
            }
            return 0;
        }
        if((argc>=9 && argc<=10) && std::string(argv[1])=="--render-logical") {
            render_logical(argv,argc>=10 && std::stoul(argv[9])!=0);
            return 0;
        }
        if(argc==5 && std::string(argv[1])=="--playlist") {
            playlist_assets(argv+1);
            return 0;
        }
        if(argc==5 && std::string(argv[1])=="--formatter") {
            formatter(argv+1);
            return 0;
        }
        if(argc==5 && std::string(argv[1])=="--phase-alignment") {
            phase_alignment(argv+1);
            return 0;
        }
        if((argc>=8 && argc<=10) && std::string(argv[1])=="--capture") {
            capture(argv,argc>=9,argc==10 && std::stoul(argv[9])!=0);
            return 0;
        }
        require(argc>=4 && argc<=9,"usage: avm_audio_tests interpreter.hex interpreter.lst audio.bin [demo.bin [formatter.bin [large_c.bin [large_cpp.bin [playlist.bin]]]]]");
        core_isa(argv); core_audio(argv); tones(argv);
        if(argc>=5) {
            char* demoargs[]{argv[0],argv[1],argv[2],argv[4]};
            demo(demoargs);
            demo(demoargs,true);
        }
        if(argc>=6) {
            char* formatargs[]{argv[0],argv[1],argv[2],argv[5]};
            formatter(formatargs);
        }
        for(int index=6;index<std::min(argc,8);++index) {
            char* largeargs[]{argv[0],argv[1],argv[2],argv[index]};
            exported_large_asset(largeargs,index==6);
        }
        if(argc==9) {
            char* args[]{argv[0],argv[1],argv[2],argv[8]}; playlist_assets(args);
        }
        return 0;
    } catch(std::exception const& e) { std::cerr<<e.what()<<'\n';return 1; }
}
