namespace mem_bump_core;

import std;

inline fn round_up(v: i64, a: i64) -> i64 {
    return ((v + a - 1) / a) * a;
}
