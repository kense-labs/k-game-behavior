import std;
import game_behavior from "..";

fn main() {
    var seq = game_behavior::BtNode { node_type: 0, child_a: 1, child_b: 0 };
    let r = game_behavior::tick_tree(seq);
    assert(r.ok && r.status == 0);

    var sel = game_behavior::BtNode { node_type: 1, child_a: 0, child_b: 1 };
    let r2 = game_behavior::tick_tree(sel);
    assert(r2.ok && r2.status == 1);

    var bad = game_behavior::BtNode { node_type: 5, child_a: 1, child_b: 1 };
    let e = game_behavior::tick_tree(bad);
    assert(!e.ok && e.rc == 1);
    assert(game_behavior::behavior_diagnostic(e.rc) == "invalid_bt_node_type");
    print("E2E OK");
}
