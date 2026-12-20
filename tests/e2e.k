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
    print("E2E OK");
}
