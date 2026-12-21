namespace video_ass;

import std;
import .internal.video_ass_core;

struct AssStyleSpec {
    play_res_x: i64 = 1920,
    play_res_y: i64 = 1080,
    font_size:  i64 = 48,
    alignment:  i64 = 2,
    outline:    i64 = 2,
}

struct AssStyle {
    ok:                     bool = false,
    rc:                     i64  = 0,
    top_aligned:            bool = false,
    scaled_height_permille: i64  = 0,
}

inline fn ass_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_play_resolution"; }
    if rc == 2 { return "invalid_font_or_outline"; }
    if rc == 3 { return "invalid_numpad_alignment"; }
    return "unknown_error";
}

inline fn read_styles(req: AssStyleSpec&) -> AssStyle {
    if req.play_res_x <= 0 || req.play_res_y <= 0 {
        return AssStyle { ok: false, rc: 1, .. };
    }
    if req.font_size <= 0 || req.outline < 0 {
        return AssStyle { ok: false, rc: 2, .. };
    }
    if req.alignment < 1 || req.alignment > 9 {
        return AssStyle { ok: false, rc: 3, .. };
    }
    return AssStyle {
        ok:                     true,
        rc:                     0,
        top_aligned:            video_ass_core::is_top_aligned(req.alignment),
        scaled_height_permille: (req.font_size * 1000) / req.play_res_y,
    };
}
