namespace column_categorical;

import std;
import .internal.column_categorical_core;

struct CatResult {
    ok:          bool = false,
    rc:          i64  = 0,
    cardinality: i64  = 0,
    code_sum:    i64  = 0,
}

inline fn categorical_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid max dictionary size"; }
    return "category cardinality exceeded max_dict";
}

inline fn encode_category(raw: const i64[:], n: i64, max_dict: i64, codes: i64[:]) -> CatResult {
    if max_dict <= 0 || max_dict > 16 || n < 0 || n > raw.len || n > codes.len {
        return CatResult { ok: false, rc: 1, cardinality: 0, code_sum: 0 };
    }
    var dict:     i64[16] = [0; 16];
    var dict_len: i64     = 0;
    var csum:     i64     = 0;
    for i in 0..n {
        let pos = column_categorical_core::find_cat(dict[..], dict_len, raw[i]);
        if pos >= 0 {
            codes[i] = pos;
            csum += pos;
        } else {
            if dict_len >= max_dict {
                return CatResult { ok: false, rc: 2, cardinality: dict_len, code_sum: 0 };
            }
            dict[dict_len] = raw[i];
            codes[i] = dict_len;
            csum += dict_len;
            dict_len += 1;
        }
    }
    return CatResult { ok: true, rc: 0, cardinality: dict_len, code_sum: csum };
}
