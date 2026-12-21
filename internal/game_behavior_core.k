namespace game_behavior_core;

import std;

inline fn eval_sequence(a: i64, b: i64) -> i64 {
    if a == 0 { return 0; }
    if a == 2 { return 2; }
    return b;
}

inline fn eval_selector(a: i64, b: i64) -> i64 {
    if a == 1 { return 1; }
    if a == 2 { return 2; }
    return b;
}
