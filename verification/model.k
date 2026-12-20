import std;
import game_behavior from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for nt in 0..3 {
        for ca in 0..3 {
            for cb in 0..2 {
                var n = game_behavior::BtNode { node_type: nt, child_a: ca, child_b: cb };
                let res = game_behavior::tick_tree(n);
                let exp = nt == 0 || nt == 1;
                let exp_s = if nt == 0 {
                    if ca == 0 { 0 } else if ca == 2 { 2 } else { cb }
                } else {
                    if ca == 1 { 1 } else if ca == 2 { 2 } else { cb }
                };
                let post = if exp {
                    res.rc == 0 && res.status == exp_s
                } else {
                    res.rc > 0 && res.status == 0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
