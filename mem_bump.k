namespace mem_bump;

import std;
import .internal.mem_bump_core;

struct BumpAllocator {
    cap:        i64 = 64,
    offset:     i64 = 0,
    high_water: i64 = 0,
    resets:     i64 = 0,
}

struct BumpSlice {
    ok:    bool = false,
    rc:    i64  = 0,
    start: i64  = 0,
    end:   i64  = 0,
}

inline fn bump_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid bump size or alignment"; }
    return "bump allocator out of space";
}

inline fn bump_offset(b: BumpAllocator&, size: i64, align: i64) -> BumpSlice {
    if b.cap <= 0 || b.offset < 0 || b.offset > b.cap || size <= 0 || align <= 0 || (align & (align - 1)) != 0 {
        return BumpSlice { ok: false, rc: 1, .. };
    }
    let aligned = mem_bump_core::round_up(b.offset, align);
    if aligned > b.cap || size > b.cap - aligned {
        return BumpSlice { ok: false, rc: 2, .. };
    }
    let end = aligned + size;
    b.offset = end;
    b.high_water = max(b.high_water, end);
    return BumpSlice { ok: true, rc: 0, start: aligned, end: end };
}

inline fn reset_bump(b: BumpAllocator&) {
    b.offset = 0;
    b.resets += 1;
}
