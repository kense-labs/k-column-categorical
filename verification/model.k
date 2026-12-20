import std;
import column_categorical from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for md in 1..4 {
        for v1 in 1..4 {
            for v2 in 1..4 {
                let raw: i64[3] = [1, v1, v2];
                var codes: i64[3] = [0; 3];
                var uniq:  i64    = 1;
                if v1 != 1 { uniq += 1; }
                if v2 != 1 && v2 != v1 { uniq += 1; }
                let exp = uniq <= md;
                let r = column_categorical::encode_category(raw[..], 3, md, codes[..]);
                let post = if exp { r.rc == 0 && r.cardinality == uniq } else { r.rc > 0 && r.code_sum == 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
