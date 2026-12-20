import std;
import os_open from "..";

fn main() {
    let r = os_open::open_uri(true, "https://kense.dev");
    assert(r.ok && r.scheme_id == 1);

    let blk = os_open::open_uri(true, "javascript:alert(1)");
    assert(!blk.ok && blk.rc == 2);
    assert(os_open::open_diagnostic(blk.rc) == "URI scheme blocked or malformed");

    assert(!os_open::open_uri(false, "https://kense.dev").ok);
    print("E2E OK");
}
