namespace cli_tty;

import std;
import .internal.cli_tty_core;

struct TermProbe {
    is_tty:    bool     = true,
    no_color:  bool     = false,
    cols:      i64      = 80,
    rows:      i64      = 24,
    term:      u8[..31] = "xterm-256color",
    colorterm: u8[..31] = "",
}

struct TermCaps {
    ok:          bool = false,
    rc:          i64  = 0,
    interactive: bool = false,
    color_level: i64  = 0, // 0=none, 1=16, 2=256, 3=truecolor
}

fn tty_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_terminal_dimensions"; }
    return "unknown_error";
}

fn detect_terminal(probe: TermProbe&) -> TermCaps {
    if probe.cols <= 0 || probe.rows <= 0 || probe.cols > 1024 || probe.rows > 512 {
        return TermCaps { ok: false, rc: 1, .. };
    }
    if !probe.is_tty || probe.no_color || probe.term[..] == "dumb" {
        return TermCaps { ok: true, rc: 0, interactive: probe.is_tty && probe.term[..] != "dumb", color_level: 0 };
    }
    let lvl = cli_tty_core::infer_color_level(probe.term[..], probe.colorterm[..]);
    return TermCaps { ok: true, rc: 0, interactive: true, color_level: lvl };
}
