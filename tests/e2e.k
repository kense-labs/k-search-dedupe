import std;
import search_dedupe from "..";

fn main() {
    let fps: i64[3] = [10, 11, 5];
    let r = search_dedupe::group_near(fps[..], 3, 1);
    assert(r.ok && r.unique_groups == 2 && r.duplicates == 1);

    let bad = search_dedupe::group_near(fps[..], 3, -1);
    assert(!bad.ok && bad.rc == 1);
    assert(search_dedupe::dedupe_diagnostic(bad.rc) == "invalid document count or hamming threshold");
    print("E2E OK");
}
