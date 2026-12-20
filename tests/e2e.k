import std;
import video_ass from "..";

fn main() {
    var s = video_ass::AssStyleSpec { play_res_x: 1920, play_res_y: 1000, font_size: 50, alignment: 8, outline: 2 };
    let r = video_ass::read_styles(s);
    assert(r.ok && r.top_aligned && r.scaled_height_permille == 50);

    var bad = video_ass::AssStyleSpec { play_res_x: 1920, play_res_y: 1080, font_size: 48, alignment: 0, outline: 2 };
    let e = video_ass::read_styles(bad);
    assert(!e.ok && e.rc == 3);
    assert(video_ass::ass_diagnostic(e.rc) == "invalid_numpad_alignment");
    assert(video_ass::ass_diagnostic(0) == "ok");
    assert(video_ass::ass_diagnostic(1) == "invalid_play_resolution");
    assert(video_ass::ass_diagnostic(2) == "invalid_font_or_outline");
    assert(video_ass::ass_diagnostic(3) == "invalid_numpad_alignment");
    assert(video_ass::ass_diagnostic(99) == "unknown_error");
    var cov_s_1 = video_ass::AssStyleSpec { play_res_x: 0, play_res_y: 1000, font_size: 50, alignment: 8, outline: 2 };
    let cov_r_1 = video_ass::read_styles(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    var cov_s_2 = video_ass::AssStyleSpec { play_res_x: 1920, play_res_y: 1000, font_size: 0, alignment: 8, outline: 2 };
    let cov_r_2 = video_ass::read_styles(cov_s_2);
    assert(!cov_r_2.ok && cov_r_2.rc == 2);
    print("E2E OK");
}
