import std;
import video_ass from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let als: i64[4] = [0, 2, 8, 10];
    let fss: i64[2] = [0, 50];
    for ai in 0..4 {
        for fi in 0..2 {
            let al = als[ai];
            let fs = fss[fi];
            var s = video_ass::AssStyleSpec { play_res_x: 1920, play_res_y: 1000, font_size: fs, alignment: al, outline: 2 };
            let res = video_ass::read_styles(s);
            let exp = (fs > 0) && (al >= 1 && al <= 9);
            let post = if exp {
                res.rc == 0 && res.top_aligned == (al >= 7) && res.scaled_height_permille == 50
            } else {
                res.rc > 0 && res.scaled_height_permille == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
