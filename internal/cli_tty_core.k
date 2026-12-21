namespace cli_tty_core;

import std;

inline fn infer_color_level(term: const u8[:], colorterm: const u8[:]) -> i64 {
    if colorterm == "truecolor" || colorterm == "24bit" {
        return 3;
    }
    if ends_with(term, "256color") {
        return 2;
    }
    if term.len > 0 {
        return 1;
    }
    return 0;
}
