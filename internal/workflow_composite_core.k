namespace workflow_composite_core;

import std;

inline fn total_steps(parent_steps: i64, child_steps: i64) -> i64 {
    return parent_steps + child_steps;
}
