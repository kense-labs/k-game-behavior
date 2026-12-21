namespace game_behavior;

import std;
import .internal.game_behavior_core;

struct BtNode {
    node_type: i64 = 0,
    child_a:   i64 = 1,
    child_b:   i64 = 1,
}

struct BtTickResult {
    ok:     bool = false,
    rc:     i64  = 0,
    status: i64  = 0,
}

inline fn behavior_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_bt_node_type"; }
    if rc == 2 { return "invalid_child_status"; }
    return "unknown_error";
}

inline fn tick_tree(req: BtNode&) -> BtTickResult {
    if req.node_type < 0 || req.node_type > 1 {
        return BtTickResult { ok: false, rc: 1, .. };
    }
    if req.child_a < 0 || req.child_a > 2 || req.child_b < 0 || req.child_b > 2 {
        return BtTickResult { ok: false, rc: 2, .. };
    }
    var st: i64 = 0;
    if req.node_type == 0 {
        st = game_behavior_core::eval_sequence(req.child_a, req.child_b);
    } else {
        st = game_behavior_core::eval_selector(req.child_a, req.child_b);
    }
    return BtTickResult { ok: true, rc: 0, status: st };
}
