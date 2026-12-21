namespace language_wordpiece;

import std;
import .internal.language_wordpiece_core;

struct PieceResult {
    ok:            bool = false,
    rc:            i64  = 0,
    pieces:        i64  = 0,
    is_unk:        bool = false,
    covered_bytes: i64  = 0,
}

inline fn wordpiece_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid max_chars limit"; }
    return "empty word or exceeds max_chars";
}

inline fn split_word(word: const u8[:], max_chars: i64) -> PieceResult {
    if max_chars < 1 {
        return PieceResult { ok: false, rc: 1, .. };
    }
    if word.len < 1 || word.len > max_chars {
        return PieceResult { ok: false, rc: 2, .. };
    }
    var pos:    i64 = 0;
    var pieces: i64 = 0;
    while pos < word.len {
        var step: i64 = 0;
        if language_wordpiece_core::has_prefix_at(word, pos, "play") { step = 4; }
        else if language_wordpiece_core::has_prefix_at(word, pos, "ing") { step = 3; }
        else if language_wordpiece_core::has_prefix_at(word, pos, "un") { step = 2; }
        else if language_wordpiece_core::has_prefix_at(word, pos, "ed") { step = 2; }
        else if language_wordpiece_core::has_prefix_at(word, pos, "er") { step = 2; }
        else if language_wordpiece_core::has_prefix_at(word, pos, "s") { step = 1; }
        if step == 0 {
            return PieceResult { ok: true, rc: 0, pieces: 1, is_unk: true, covered_bytes: word.len };
        }
        pos += step;
        pieces += 1;
    }
    return PieceResult { ok: true, rc: 0, pieces: pieces, is_unk: false, covered_bytes: pos };
}
