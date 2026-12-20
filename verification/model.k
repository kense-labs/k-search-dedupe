import std;
import search_dedupe from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for mh in -1..4 {
        for f1 in 0..4 {
            let fps: i64[2] = [0, f1];
            let exp = mh >= 0;
            let dist = (f1 & 1) + ((f1 >> 1) & 1);
            let wg = if dist <= mh { 1 } else { 2 };
            let wd = 2 - wg;
            let r = search_dedupe::group_near(fps[..], 2, mh);
            let post = if exp { r.rc == 0 && r.unique_groups == wg && r.duplicates == wd } else { r.rc > 0 && r.unique_groups == 0 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
