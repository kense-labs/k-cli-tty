import std;
import cli_tty from "..";

fn main() {
    var p1 = cli_tty::TermProbe { is_tty: true, no_color: false, cols: 120, rows: 40, term: "xterm-256color", colorterm: "truecolor" };
    let c1 = cli_tty::detect_terminal(p1);
    assert(c1.ok && c1.interactive && c1.color_level == 3);

    var p2 = cli_tty::TermProbe { is_tty: true, no_color: false, cols: 80, rows: 24, term: "dumb", colorterm: "truecolor" };
    let c2 = cli_tty::detect_terminal(p2);
    assert(c2.ok && !c2.interactive && c2.color_level == 0);

    var bad = cli_tty::TermProbe { is_tty: true, no_color: false, cols: 0, rows: 24, term: "xterm", colorterm: "" };
    let e = cli_tty::detect_terminal(bad);
    assert(!e.ok && e.rc == 1);
    assert(cli_tty::tty_diagnostic(e.rc) == "invalid_terminal_dimensions");
    assert(cli_tty::tty_diagnostic(99) == "unknown_error");
    var p3 = cli_tty::TermProbe { is_tty: true, no_color: false, cols: 80, rows: 24, term: "xterm-256color", colorterm: "" };
    assert(cli_tty::detect_terminal(p3).color_level == 2);
    var p4 = cli_tty::TermProbe { is_tty: true, no_color: false, cols: 80, rows: 24, term: "xterm", colorterm: "" };
    assert(cli_tty::detect_terminal(p4).color_level == 1);
    var p5 = cli_tty::TermProbe { is_tty: true, no_color: false, cols: 80, rows: 24, term: "", colorterm: "" };
    assert(cli_tty::detect_terminal(p5).color_level == 0);
    print("E2E OK");
}
