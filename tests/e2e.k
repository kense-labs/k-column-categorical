import std;
import column_categorical from "..";

fn main() {
    let raw: i64[4] = [10, 20, 10, 20];
    var codes: i64[4] = [0; 4];
    let r = column_categorical::encode_category(raw[..], 4, 2, codes[..]);
    assert(r.ok && r.cardinality == 2 && codes[0] == 0 && codes[1] == 1 && codes[2] == 0 && r.code_sum == 2);

    let raw3: i64[3] = [1, 2, 3];
    let bad = column_categorical::encode_category(raw3[..], 3, 2, codes[..]);
    assert(!bad.ok && bad.rc == 2);
    assert(column_categorical::categorical_diagnostic(bad.rc) == "category cardinality exceeded max_dict");
    // edge coverage
    let inv = column_categorical::encode_category(raw[..], 4, 0, codes[..]);
    assert(!inv.ok && inv.rc == 1 && column_categorical::categorical_diagnostic(inv.rc) == "invalid max dictionary size");
    print("E2E OK");
}
