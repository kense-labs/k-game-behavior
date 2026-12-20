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
    assert(game_behavior::behavior_diagnostic(0) == "ok");
    assert(game_behavior::behavior_diagnostic(1) == "invalid_bt_node_type");
    assert(game_behavior::behavior_diagnostic(2) == "invalid_child_status");
    assert(game_behavior::behavior_diagnostic(99) == "unknown_error");
    var cov_s_1 = game_behavior::BtNode { node_type: 0, child_a: -1, child_b: 0 };
    let cov_r_1 = game_behavior::tick_tree(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 2);
    print("E2E OK");
}
