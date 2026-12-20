import std;
import mem_bump from "..";

fn main() {
    var b = mem_bump::BumpAllocator { cap: 32, .. };
    let s1 = mem_bump::bump_offset(b, 3, 1);
    let s2 = mem_bump::bump_offset(b, 12, 4);
    assert(s1.ok && s1.start == 0 && s2.ok && s2.start == 4 && s2.end == 16);
    let s3 = mem_bump::bump_offset(b, 16, 16);
    assert(s3.ok && s3.start == 16 && s3.end == 32);

    let full = mem_bump::bump_offset(b, 1, 1);
    assert(!full.ok && full.rc == 2);
    assert(mem_bump::bump_diagnostic(full.rc) == "bump allocator out of space");

    mem_bump::reset_bump(b);
    assert(b.offset == 0 && b.high_water == 32 && b.resets == 1);
    let e1 = mem_bump::bump_offset(b, 0, 4);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
