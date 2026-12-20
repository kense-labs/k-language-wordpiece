import std;
import language_wordpiece from "..";

fn main() {
    let r = language_wordpiece::split_word("playing", 16);
    assert(r.ok && !r.is_unk && r.pieces == 2 && r.covered_bytes == 7);
    let unk = language_wordpiece::split_word("xyz", 16);
    assert(unk.ok && unk.is_unk && unk.pieces == 1 && unk.covered_bytes == 3);

    let bad = language_wordpiece::split_word("playing", 4);
    assert(!bad.ok && bad.rc == 2);
    assert(language_wordpiece::wordpiece_diagnostic(bad.rc) == "empty word or exceeds max_chars");
    print("E2E OK");
}
