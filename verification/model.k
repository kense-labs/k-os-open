import std;
import os_open from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let uris = [
        "https://a.io",
        "http://b.io",
        "mailto:a@b.io",
        "file:///tmp/x",
        "javascript:1",
        "cmd:calc",
        "https://",
        "",
    ];
    let schemes = [1, 2, 3, 4, 0, 0, 0, 0];
    for av in 0..2 {
        for i in 0..8 {
            let exp = av == 1 && schemes[i] > 0;
            let r = os_open::open_uri(av == 1, uris[i]);
            let post = if exp { r.rc == 0 && r.scheme_id == schemes[i] } else { r.rc > 0 && r.scheme_id == 0 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
