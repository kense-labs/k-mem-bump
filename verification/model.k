import std;
import mem_bump from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let aligns = [1, 3, 4, 8];
    let sizes = [0, 4, 8, 16];
    for cur in 0..4 {
        let off = cur * 8;
        for ai in 0..4 {
            let al = aligns[ai];
            for si in 0..4 {
                let sz = sizes[si];
                var b = mem_bump::BumpAllocator { cap: 32, offset: off, high_water: off, .. };
                let ok_al = (al & (al - 1)) == 0;
                var exp = false;
                var st: i64 = 0;
                if sz > 0 && ok_al {
                    st = ((off + al - 1) / al) * al;
                    if st + sz <= 32 { exp = true; }
                }
                let r = mem_bump::bump_offset(b, sz, al);
                let post = if exp {
                    r.rc == 0 && r.start == st && r.end == st + sz && b.offset == r.end && b.high_water >= r.end
                } else {
                    r.rc > 0 && b.offset == off
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
