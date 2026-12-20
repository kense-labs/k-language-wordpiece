import std;
import language_wordpiece from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let mxs = [3, 4, 7, 12];
    for mi in 0..4 {
        let mx = mxs[mi];
        for wi in 0..3 {
            let w = if wi == 0 { "play" } else if wi == 1 { "playing" } else { "abc" };
            let res = language_wordpiece::split_word(w, mx);
            let expected = w.len <= mx;
            let post = if expected {
                res.rc == 0 && res.covered_bytes == w.len && res.is_unk == (wi == 2)
            } else {
                res.rc == 2
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
