namespace workflow_composite;

import std;
import .internal.workflow_composite_core;

struct ExpandPlan {
    ok:         bool = false,
    rc:         i64  = 0,
    flat_steps: i64  = 0,
}

inline fn composite_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_step_counts"; }
    if rc == 2 { return "composite_nesting_depth_exceeded"; }
    if rc == 3 { return "expanded_step_limit_exceeded"; }
    return "unknown_error";
}

inline fn expand_steps(parent_steps: i64, child_steps: i64, depth: i64, max_depth: i64, max_steps: i64) -> ExpandPlan {
    if parent_steps <= 0 || child_steps < 0 || depth < 0 || max_depth < 0 || max_steps <= 0 {
        return ExpandPlan { ok: false, rc: 1, .. };
    }
    if depth > max_depth {
        return ExpandPlan { ok: false, rc: 2, .. };
    }
    let total = workflow_composite_core::total_steps(parent_steps, child_steps);
    if total > max_steps {
        return ExpandPlan { ok: false, rc: 3, flat_steps: total };
    }
    return ExpandPlan { ok: true, rc: 0, flat_steps: total };
}
