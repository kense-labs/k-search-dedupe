namespace search_dedupe;

import std;
import .internal.search_dedupe_core;

struct DedupeReport {
    ok:            bool = false,
    rc:            i64  = 0,
    unique_groups: i64  = 0,
    duplicates:    i64  = 0,
}

fn dedupe_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid document count or hamming threshold";
}

fn group_near(fps: const i64[:], count: i64, max_hamming: i64) -> DedupeReport {
    if count <= 0 || count > 16 || count > fps.len || max_hamming < 0 || max_hamming > 16 {
        return DedupeReport { ok: false, rc: 1, unique_groups: 0, duplicates: 0 };
    }
    var reps:   i64[16] = [0; 16];
    var groups: i64     = 0;
    var dups:   i64     = 0;
    for i in 0..count {
        var matched = false;
        for g in 0..groups {
            let j = reps[(g) & 15];
            if search_dedupe_core::hamming16(fps[i], fps[j]) <= max_hamming {
                matched = true;
                break;
            }
        }
        if matched {
            dups += 1;
        } else {
            reps[(groups) & 15] = i;
            groups += 1;
        }
    }
    return DedupeReport { ok: true, rc: 0, unique_groups: groups, duplicates: dups };
}
