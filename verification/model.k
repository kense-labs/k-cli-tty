import std;
import cli_tty from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for cols_i in 0..2 {
        for tty_i in 0..2 {
            for nc_i in 0..2 {
                for tm_i in 0..3 {
                    let cols = if cols_i == 0 { 0 } else { 80 };
                    let term = if tm_i == 0 { "dumb" } else if tm_i == 1 { "xterm-256color" } else { "vt100" };
                    var p = cli_tty::TermProbe { is_tty: tty_i == 1, no_color: nc_i == 1, cols: cols, rows: 24, term: term, colorterm: "" };
                    let exp = cols > 0;
                    let want_lvl = if !exp || tty_i == 0 || nc_i == 1 || tm_i == 0 { 0 } else if tm_i == 1 { 2 } else { 1 };
                    let r = cli_tty::detect_terminal(p);
                    let post = if exp { r.rc == 0 && r.color_level == want_lvl } else { r.rc == 1 && r.color_level == 0 };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
