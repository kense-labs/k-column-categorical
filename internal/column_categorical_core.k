namespace column_categorical_core;

import std;

inline fn find_cat(dict: const i64[:], len: i64, v: i64) -> i64 {
    for i in 0..len {
        if dict[i] == v { return i; }
    }
    return -1;
}
