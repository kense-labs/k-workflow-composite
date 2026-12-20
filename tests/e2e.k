import std;
import workflow_composite from "..";

fn main() {
    let ok = workflow_composite::expand_steps(2, 3, 1, 3, 10);
    assert(ok.ok && ok.flat_steps == 5);

    let deep = workflow_composite::expand_steps(2, 3, 4, 3, 10);
    assert(!deep.ok && deep.rc == 2);
    assert(workflow_composite::composite_diagnostic(deep.rc) == "composite_nesting_depth_exceeded");
    assert(workflow_composite::composite_diagnostic(3) == "expanded_step_limit_exceeded");
    assert(workflow_composite::composite_diagnostic(99) == "unknown_error");
    let e1 = workflow_composite::expand_steps(0, 1, 0, 3, 10);
    assert(!e1.ok && e1.rc == 1);
    let e3 = workflow_composite::expand_steps(6, 6, 1, 3, 10);
    assert(!e3.ok && e3.rc == 3);
    print("E2E OK");
}
