#include <absim.hpp>
#include "interp/avm_spi_observer.hpp"
#include "runner_selection.h"
#include "runner_parallel.h"

#include <algorithm>
#include <cctype>
#include <cstdint>
#include <cstdlib>
#include <filesystem>
#include <fstream>
#include <iomanip>
#include <iostream>
#include <memory>
#include <sstream>
#include <stdexcept>
#include <string>
#include <string_view>
#include <system_error>
#include <vector>

#ifndef AVM_TEST_ASM_DIR
#error "AVM_TEST_ASM_DIR must be defined by CMake"
#endif

#ifndef AVM_TEST_C_DIR
#error "AVM_TEST_C_DIR must be defined by CMake"
#endif

#ifndef AVM_TEST_CXX_DIR
#error "AVM_TEST_CXX_DIR must be defined by CMake"
#endif

#ifndef AVM_TEST_BIN_DIR
#error "AVM_TEST_BIN_DIR must be defined by CMake"
#endif

#ifndef AVM_TEST_C_BIN_DIR
#error "AVM_TEST_C_BIN_DIR must be defined by CMake"
#endif

#ifndef AVM_TEST_CXX_BIN_DIR
#error "AVM_TEST_CXX_BIN_DIR must be defined by CMake"
#endif

#ifndef AVM_TEST_OPT_LEVELS
#error "AVM_TEST_OPT_LEVELS must be defined by CMake"
#endif

#ifndef AVM_TEST_INTERPRETER_HEX
#error "AVM_TEST_INTERPRETER_HEX must be defined by CMake"
#endif

#ifndef AVM_TEST_ADVANCE_LIMIT
#define AVM_TEST_ADVANCE_LIMIT 60000000000000ull
#endif

namespace {

namespace fs = std::filesystem;

constexpr std::uint64_t kDefaultAdvanceLimit = AVM_TEST_ADVANCE_LIMIT;
constexpr std::string_view kFailBanner[] = {
    "#####    ###    #####  #      ",
    "#       #   #     #    #      ",
    "####    #####     #    #      ",
    "#       #   #     #    #      ",
    "#       #   #   #####  #####  ",
};

enum class test_kind_t {
    assembly,
    c,
    cpp,
};

struct options_t {
    fs::path manifest = AVM_TEST_MANIFEST;
    bool source_override = false;
    fs::path interpreter = AVM_TEST_INTERPRETER_HEX;
    fs::path asm_dir = AVM_TEST_ASM_DIR;
    fs::path c_dir = AVM_TEST_C_DIR;
    fs::path cpp_dir = AVM_TEST_CXX_DIR;
    fs::path asm_bin_dir = AVM_TEST_BIN_DIR;
    fs::path c_bin_dir = AVM_TEST_C_BIN_DIR;
    fs::path cpp_bin_dir = AVM_TEST_CXX_BIN_DIR;
    std::uint64_t advance_limit = kDefaultAdvanceLimit;
    bool verbose = false;
    bool fxc = false;
    std::size_t jobs = 0;
    runner_selection selection;
    std::vector<std::string> optimizations = runner_optimizations(AVM_TEST_OPT_LEVELS);
};

struct test_case_t {
    test_kind_t kind;
    std::string optimization;
    fs::path source;
    fs::path expected;
    fs::path image;
    fs::path actual;
};

struct failure_t {
    std::string label;
    std::string message;
};

std::string usage_text()
{
    return
        "Usage: avm_tests [--manifest FILE] [--interpreter FILE] [--asm-dir DIR] "
        "[--c-dir DIR] [--cpp-dir DIR] [--bin-dir DIR] "
        "[--c-bin-dir DIR] [--cpp-bin-dir DIR] "
        "[--advance-limit PICOSECONDS] [--jobs N] [--verbose] [--fxc] [--filter REGEX] [--opt O0,O2] [--list]\n"
        "Filter searches source stems; --opt selects compiled tests (ASM runs once).\n"
        "--jobs defaults to logical processor count; --jobs 1 runs sequentially.\n"
        "--list needs no interpreter or built images. No filter selects core fixtures.\n"
        "Configured builds read the fixture manifest; source overrides select isolated directories.";
}

[[noreturn]] void usage_error(std::string const& message)
{
    throw std::runtime_error(message + "\n" + usage_text());
}

std::uint64_t parse_u64(std::string_view text, std::string_view option)
{
    std::size_t consumed = 0;
    unsigned long long value = 0;
    try {
        value = std::stoull(std::string(text), &consumed, 0);
    }
    catch(std::exception const&) {
        usage_error("Invalid integer for " + std::string(option) + ": " +
                    std::string(text));
    }
    if(consumed != text.size() || value == 0)
        usage_error("Invalid positive integer for " + std::string(option) +
                    ": " + std::string(text));
    return static_cast<std::uint64_t>(value);
}

options_t parse_options(int argc, char** argv)
{
    options_t options;

    for(int i = 1; i < argc; ++i) {
        std::string_view arg(argv[i]);
        auto require_value = [&](std::string_view option) -> std::string_view {
            if(i + 1 >= argc)
                usage_error("Missing value for " + std::string(option));
            return argv[++i];
        };

        if(arg == "--interpreter")
            options.interpreter = require_value(arg);
        else if(arg == "--manifest")
            options.manifest = require_value(arg);
        else if(arg == "--asm-dir") {
            options.asm_dir = require_value(arg);
            options.source_override = true;
        }
        else if(arg == "--c-dir") {
            options.c_dir = require_value(arg);
            options.source_override = true;
        }
        else if(arg == "--cpp-dir") {
            options.cpp_dir = require_value(arg);
            options.source_override = true;
        }
        else if(arg == "--bin-dir")
            options.asm_bin_dir = require_value(arg);
        else if(arg == "--c-bin-dir")
            options.c_bin_dir = require_value(arg);
        else if(arg == "--cpp-bin-dir")
            options.cpp_bin_dir = require_value(arg);
        else if(arg == "--advance-limit")
            options.advance_limit = parse_u64(require_value(arg), arg);
        else if(arg == "--jobs")
            options.jobs = runner_parse_jobs(std::string(require_value(arg)));
        else if(arg == "--verbose")
            options.verbose = true;
        else if(arg == "--fxc")
            options.fxc = true;
        else if(arg == "--filter")
            options.selection.filter(std::string(require_value(arg)));
        else if(arg == "--opt")
            options.optimizations = runner_optimizations(std::string(require_value(arg)));
        else if(arg == "--list")
            options.selection.list = true;
        else if(arg == "-h" || arg == "--help") {
            std::cout << usage_text() << '\n';
            std::exit(0);
        }
        else
            usage_error("Unknown option: " + std::string(arg));
    }

    return options;
}

fs::path require_file(fs::path const& path, std::string_view description)
{
    std::error_code ec;
    fs::path absolute = fs::absolute(path, ec);
    if(ec)
        throw std::runtime_error(
            "Unable to resolve " + std::string(description) + ": " +
            path.string() + ": " + ec.message());
    if(!fs::is_regular_file(absolute, ec) || ec)
        throw std::runtime_error(
            std::string(description) + " does not exist: " + absolute.string());
    return absolute;
}

fs::path require_directory(fs::path const& path, std::string_view description)
{
    std::error_code ec;
    fs::path absolute = fs::absolute(path, ec);
    if(ec)
        throw std::runtime_error(
            "Unable to resolve " + std::string(description) + ": " +
            path.string() + ": " + ec.message());
    if(!fs::is_directory(absolute, ec) || ec)
        throw std::runtime_error(
            std::string(description) + " does not exist: " + absolute.string());
    return absolute;
}

std::vector<std::uint8_t> read_binary_file(fs::path const& filename)
{
    std::ifstream input(filename, std::ios::binary);
    if(!input)
        throw std::runtime_error("Unable to open file: " + filename.string());

    input.seekg(0, std::ios::end);
    std::streamoff const length = input.tellg();
    if(length < 0)
        throw std::runtime_error(
            "Unable to determine file size: " + filename.string());
    input.seekg(0, std::ios::beg);

    std::vector<std::uint8_t> data(static_cast<std::size_t>(length));
    if(!data.empty()) {
        input.read(reinterpret_cast<char*>(data.data()),
                   static_cast<std::streamsize>(data.size()));
        if(!input)
            throw std::runtime_error(
                "Unable to read file: " + filename.string());
    }
    return data;
}

void write_binary_file(fs::path const& filename,
                       std::vector<std::uint8_t> const& data)
{
    std::error_code ec;
    if(!filename.parent_path().empty())
        fs::create_directories(filename.parent_path(), ec);
    if(ec)
        throw std::runtime_error(
            "Unable to create output directory for " + filename.string() +
            ": " + ec.message());

    std::ofstream output(filename, std::ios::binary);
    if(!output)
        throw std::runtime_error("Unable to create file: " + filename.string());
    if(!data.empty())
        output.write(reinterpret_cast<char const*>(data.data()),
                     static_cast<std::streamsize>(data.size()));
    if(!output)
        throw std::runtime_error("Unable to write file: " + filename.string());
}

std::vector<std::uint8_t> normalize_newlines(
    std::vector<std::uint8_t> const& data)
{
    std::vector<std::uint8_t> normalized;
    normalized.reserve(data.size());
    for(std::uint8_t byte : data)
        if(byte != static_cast<std::uint8_t>('\r'))
            normalized.push_back(byte);
    return normalized;
}

std::vector<std::string> split_lines(std::vector<std::uint8_t> const& bytes)
{
    std::vector<std::string> lines;
    std::string line;
    for(std::uint8_t byte : bytes) {
        if(byte == static_cast<std::uint8_t>('\n')) {
            lines.push_back(std::move(line));
            line.clear();
        }
        else {
            line.push_back(static_cast<char>(byte));
        }
    }
    if(!line.empty() || (!bytes.empty() && bytes.back() != '\n'))
        lines.push_back(std::move(line));
    return lines;
}

std::string escaped(std::string_view text)
{
    std::ostringstream output;
    for(unsigned char ch : text) {
        switch(ch) {
        case '\\': output << "\\\\"; break;
        case '\t': output << "\\t"; break;
        case '\n': output << "\\n"; break;
        case '\r': output << "\\r"; break;
        default:
            if(std::isprint(ch))
                output << static_cast<char>(ch);
            else
                output << "\\x" << std::hex << std::setw(2)
                       << std::setfill('0') << static_cast<unsigned>(ch)
                       << std::dec << std::setfill(' ');
            break;
        }
    }
    return output.str();
}

std::string output_diff(std::vector<std::uint8_t> const& expected_raw,
                        std::vector<std::uint8_t> const& actual_raw,
                        fs::path const& expected_path,
                        fs::path const& actual_path)
{
    auto const expected = normalize_newlines(expected_raw);
    auto const actual = normalize_newlines(actual_raw);

    std::size_t first_byte = 0;
    while(first_byte < expected.size() && first_byte < actual.size() &&
          expected[first_byte] == actual[first_byte])
        ++first_byte;

    auto const expected_lines = split_lines(expected);
    auto const actual_lines = split_lines(actual);
    std::size_t first_line = 0;
    while(first_line < expected_lines.size() &&
          first_line < actual_lines.size() &&
          expected_lines[first_line] == actual_lines[first_line])
        ++first_line;

    std::ostringstream message;
    message << "serial output did not match\n"
            << "expected: " << expected_path << '\n'
            << "actual:   " << actual_path << '\n'
            << "expected bytes: " << expected_raw.size()
            << " (" << expected.size() << " after CR removal)\n"
            << "actual bytes:   " << actual_raw.size()
            << " (" << actual.size() << " after CR removal)\n"
            << "first differing normalized byte: " << first_byte << '\n';

    if(first_line < expected_lines.size() || first_line < actual_lines.size()) {
        message << "first differing line: " << (first_line + 1) << '\n'
                << "diff (up to 12 differing lines):\n";
        std::size_t const end = std::min<std::size_t>(
            std::max(expected_lines.size(), actual_lines.size()),
            first_line + 12);
        for(std::size_t line = first_line; line < end; ++line) {
            if(line < expected_lines.size())
                message << "- " << std::setw(5) << (line + 1) << "  "
                        << escaped(expected_lines[line]) << '\n';
            else
                message << "- " << std::setw(5) << (line + 1)
                        << "  <missing>\n";

            if(line < actual_lines.size())
                message << "+ " << std::setw(5) << (line + 1) << "  "
                        << escaped(actual_lines[line]) << '\n';
            else
                message << "+ " << std::setw(5) << (line + 1)
                        << "  <missing>\n";
        }
    }

    return message.str();
}

void load_file(absim::arduboy_t& arduboy,
               fs::path const& filename,
               char const* synthetic_name)
{
    std::ifstream input(filename, std::ios::binary);
    if(!input)
        throw std::runtime_error(
            "Unable to open input file: " + filename.string());

    std::string error = arduboy.load_file(synthetic_name, input);
    if(!error.empty())
        throw std::runtime_error(
            "Ardens could not load " + filename.string() + ": " + error);
}

std::vector<std::uint8_t> run_image(fs::path const& interpreter,
                                    fs::path const& image,
                                    std::uint64_t advance_limit,
                                    bool fxc, bool check_native_bounds)
{
    auto arduboy = std::make_unique<absim::arduboy_t>();
    if(fxc) {
        // FX-C serial-flash chip select is PE2 instead of the default PD1 line.
        arduboy->program_state.cfg.fxport_reg = absim::reg::addr::PORTE;
        arduboy->program_state.cfg.fxport_mask = 1u << 2;
    }
    arduboy->reset();

    load_file(*arduboy, interpreter, "interpreter.hex");
    load_file(*arduboy, image, "fxdata.bin");

    auto& cpu = arduboy->core_state.cpu;
    cpu.serial_bytes.clear();
    cpu.autobreaks.reset();
    cpu.enabled_autobreaks.reset();
    cpu.enabled_autobreaks.set(absim::AB_BREAK);
    if(check_native_bounds)
        cpu.enabled_autobreaks.set(absim::AB_OOB_DEREF);
    avm_test::observe_spi_writes(cpu);

    arduboy->debugger_state.allow_nonstep_breakpoints = true;
    arduboy->debugger_state.paused = false;
    arduboy->advance(advance_limit);

    if(check_native_bounds && cpu.autobreaks.test(absim::AB_OOB_DEREF))
        throw std::runtime_error("The interpreter dereferenced an out-of-bounds native address");

    if(!arduboy->debugger_state.paused ||
       !cpu.autobreaks.test(absim::AB_BREAK)) {
        std::ostringstream message;
        message << "The emulator did not reach SYS debug_break before the "
                << (double(advance_limit) * 1e-12) << " second limit"
                << "\nexecuted cycles: " << cpu.cycle_count
                << "\nserial bytes captured: " << cpu.serial_bytes.size()
                << "\nactual serial output (escaped): ";

        if(cpu.serial_bytes.empty()) {
            message << "<empty>";
        }
        else {
            std::string_view const serial_output(
                reinterpret_cast<char const*>(cpu.serial_bytes.data()),
                cpu.serial_bytes.size());
            message << escaped(serial_output);
        }

        throw std::runtime_error(message.str());
    }

    cpu.update_all();
    return cpu.serial_bytes;
}

std::string lowercase(std::string value)
{
    std::transform(value.begin(), value.end(), value.begin(),
        [](unsigned char ch) { return static_cast<char>(std::tolower(ch)); });
    return value;
}

void append_tests(std::vector<test_case_t>& tests,
                  test_kind_t kind,
                  fs::path const& source_dir,
                  fs::path const& bin_dir,
                  std::string_view extension,
                  std::vector<std::string> const& optimization_levels)
{
    std::error_code ec;
    for(fs::directory_iterator it(source_dir, ec), end;
        it != end;
        it.increment(ec)) {
        if(ec)
            throw std::runtime_error(
                "Unable to enumerate test source directory " +
                source_dir.string() + ": " + ec.message());

        fs::directory_entry const& entry = *it;
        if(!entry.is_regular_file(ec)) {
            if(ec)
                throw std::runtime_error(
                    "Unable to inspect " + entry.path().string() + ": " +
                    ec.message());
            continue;
        }

        fs::path source = entry.path();
        if(lowercase(source.extension().string()) != extension)
            continue;

        std::string const stem = source.stem().string();
        auto add_test = [&](std::string const& optimization) {
            fs::path image_dir = optimization.empty()
                ? bin_dir : bin_dir / optimization;
            tests.push_back({
                kind,
                optimization,
                source,
                source.parent_path() / (stem + "_output.txt"),
                image_dir / (stem + ".bin"),
                image_dir / (stem + "_actual.txt"),
            });
        };
        if(kind == test_kind_t::assembly)
            add_test("");
        else
            for(std::string const& optimization : optimization_levels)
                add_test(optimization);
    }
    if(ec)
        throw std::runtime_error(
            "Unable to enumerate test source directory " +
            source_dir.string() + ": " + ec.message());
}

std::vector<test_case_t> discover_tests(options_t const& options)
{
    std::vector<test_case_t> tests;
    auto const& optimization_levels = options.optimizations;
    if(!options.source_override) {
        std::ifstream manifest(options.manifest);
        if(!manifest)
            throw std::runtime_error("Unable to open fixture manifest: " + options.manifest.string());
        std::string line;
        while(std::getline(manifest, line)) {
            if(!line.empty() && line.back() == '\r') line.pop_back();
            std::vector<std::string> fields;
            std::istringstream record(line);
            std::string field;
            while(std::getline(record, field, '\t')) fields.push_back(field);
            if(fields.size() != 5)
                throw std::runtime_error("Invalid fixture manifest record: " + line);
            test_kind_t kind;
            fs::path bin;
            if(fields[0] == "ASM") { kind = test_kind_t::assembly; bin = options.asm_bin_dir; }
            else if(fields[0] == "C") { kind = test_kind_t::c; bin = options.c_bin_dir; }
            else if(fields[0] == "CXX") { kind = test_kind_t::cpp; bin = options.cpp_bin_dir; }
            else throw std::runtime_error("Invalid fixture language: " + fields[0]);
            fs::path source(fields[2]);
            auto const stem = source.stem().string();
            if(!options.selection.matches(stem) ||
               (options.selection.expression.empty() && fields[4] != "core")) continue;
            std::istringstream variants(fields[1]);
            while(std::getline(variants, field, ',')) {
                std::string opt = field == "ASM" ? "" : field;
                if(!opt.empty() && std::find(optimization_levels.begin(), optimization_levels.end(), opt) == optimization_levels.end()) continue;
                fs::path image_dir = opt.empty() ? bin : bin / opt;
                tests.push_back({kind, opt, source, fields[3], image_dir / (stem + ".bin"),
                                 image_dir / (stem + "_actual.txt")});
            }
        }
        if(!manifest.eof()) throw std::runtime_error("Unable to read fixture manifest");
    }
    else {
    append_tests(tests, test_kind_t::assembly, options.asm_dir,
                 options.asm_bin_dir, ".asm", optimization_levels);
    append_tests(tests, test_kind_t::c, options.c_dir,
                 options.c_bin_dir, ".c", optimization_levels);
    append_tests(tests, test_kind_t::cpp, options.cpp_dir,
                 options.cpp_bin_dir, ".cpp", optimization_levels);
    // Exception fixtures are built with -fexceptions and linked with the EH
    // runtime, and static typeid fixtures are built with -frtti. Each builds
    // with its own options, so they run only when a filter selects them, such
    // as the avm_eh_catch_all_run or avm_rtti_static_run target, and never in
    // an unfiltered suite.
    tests.erase(std::remove_if(tests.begin(), tests.end(), [&](test_case_t const& test) {
        std::string const stem = test.source.stem().string();
        if(options.selection.expression.empty() &&
           (stem.rfind("eh_", 0) == 0 || stem.rfind("rtti_", 0) == 0))
            return true;
        return !options.selection.matches(stem);
    }), tests.end());
    }

    std::sort(tests.begin(), tests.end(),
        [](test_case_t const& lhs, test_case_t const& rhs) {
            if(lhs.kind != rhs.kind)
                return static_cast<unsigned>(lhs.kind) <
                       static_cast<unsigned>(rhs.kind);
            if(lhs.source.filename() != rhs.source.filename())
                return lowercase(lhs.source.filename().string()) <
                       lowercase(rhs.source.filename().string());
            return lhs.optimization < rhs.optimization;
        });
    return tests;
}

std::string test_label(test_case_t const& test)
{
    std::string_view prefix;
    switch(test.kind) {
    case test_kind_t::assembly: prefix = "[ASM] "; break;
    case test_kind_t::c:        prefix = "[C  ] "; break;
    case test_kind_t::cpp:      prefix = "[C++] "; break;
    }
    std::string label(prefix);
    if(!test.optimization.empty())
        label.insert(label.find(']'), " " + test.optimization);
    return label + test.source.filename().string();
}

void run_test(test_case_t const& test,
              fs::path const& interpreter,
              std::uint64_t advance_limit,
              bool fxc, bool verbose, std::ostream& log)
{
    if(test.expected != "@PASS") require_file(test.expected, "expected-output file");
    require_file(test.image, "built AVM test image");

    if(verbose) {
        log << "    source:      " << test.source << '\n'
                  << "    image:       " << test.image << '\n'
                  << "    expected:    " << test.expected << '\n';
    }

    std::vector<std::uint8_t> const expected = test.expected == "@PASS"
        ? std::vector<std::uint8_t>{'P', '\n'} : read_binary_file(test.expected);
    // Flash reads must not issue an AVR SRAM load at the guest AS0 address.
    bool const check_native_bounds = test.source.stem() == "flash_window_loads";
    std::vector<std::uint8_t> const actual =
        run_image(interpreter, test.image, advance_limit, fxc, check_native_bounds);

    if(normalize_newlines(actual) != normalize_newlines(expected)) {
        write_binary_file(test.actual, actual);
        throw std::runtime_error(
            output_diff(expected, actual, test.expected, test.actual));
    }

    std::error_code ec;
    fs::remove(test.actual, ec);
}

} // namespace

int main(int argc, char** argv)
{
    try {
        options_t options = parse_options(argc, argv);
        options.asm_dir = require_directory(
            options.asm_dir, "assembly test source directory");
        options.c_dir = require_directory(
            options.c_dir, "C test source directory");
        options.cpp_dir = require_directory(
            options.cpp_dir, "C++ test source directory");
        std::vector<test_case_t> const tests = discover_tests(options);
        if(tests.empty())
            throw std::runtime_error("No tests match the requested selection");
        if(options.selection.list) {
            for(auto const& test : tests) std::cout << test_label(test) << '\n';
            return 0;
        }
        runner_elapsed elapsed;
        options.interpreter = require_file(options.interpreter, "AVM interpreter HEX image");

        std::size_t result_column = 0;
        for(test_case_t const& test : tests)
            result_column = std::max(result_column, test_label(test).size());
        result_column += 2;

        auto const workers = runner_worker_count(options.jobs, tests.size());
        std::cout << "Running " << tests.size()
                  << " AVM test(s) with " << workers << " worker(s)\n" << std::flush;
        if(options.verbose) {
            std::cout << "  interpreter: " << options.interpreter << '\n'
                      << "  ASM sources: " << options.asm_dir << '\n'
                      << "  C sources:   " << options.c_dir << '\n'
                      << "  C++ sources: " << options.cpp_dir << '\n'
                      << "  ASM images:  " << options.asm_bin_dir << '\n'
                      << "  C images:    " << options.c_bin_dir << '\n'
                      << "  C++ images:  " << options.cpp_bin_dir << '\n'
                      << "  time limit (ps): " << options.advance_limit << "\n\n";
        }

        struct result_t {
            std::string log;
            std::string error;
            bool failed = false;
        };
        std::vector<result_t> results(tests.size());
        runner_parallel_for(tests.size(), workers, [&](std::size_t, std::size_t i) {
            std::ostringstream log;
            try {
                run_test(tests[i], options.interpreter, options.advance_limit, options.fxc,
                         options.verbose, log);
            }
            catch(std::exception const& error) {
                results[i].failed = true;
                results[i].error = error.what();
            }
            results[i].log = log.str();
        });

        std::vector<failure_t> failures;
        for(std::size_t i = 0; i < tests.size(); ++i) {
            std::string const label = test_label(tests[i]);
            std::cout << results[i].log;
            if(results[i].failed) {
                failures.push_back({label, results[i].error});
                std::cout << std::left
                          << std::setw(static_cast<int>(result_column)) << label
                          << "FAIL\n\n";
                for(std::string_view line : kFailBanner)
                    std::cout << "    " << line << '\n';
                std::cout << std::right << '\n' << std::flush;
                continue;
            }

            std::cout << std::left
                      << std::setw(static_cast<int>(result_column)) << label
                      << "PASS\n" << std::right << std::flush;
        }

        if(!failures.empty()) {
            std::cout << "\n" << failures.size() << " of " << tests.size()
                      << " test(s) failed:\n";
            for(failure_t const& failure : failures)
                std::cout << "\n--- " << failure.label << " ---\n"
                          << failure.message;
            if(!failures.back().message.empty() &&
               failures.back().message.back() != '\n')
                std::cout << '\n';
            return 1;
        }

        std::cout << "\nAll " << tests.size() << " AVM test(s) passed.\n";
        return 0;
    }
    catch(std::exception const& error) {
        std::cerr << "avm_tests: error: " << error.what() << '\n';
        return 2;
    }
}
