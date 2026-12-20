import std;
import workflow_composite from "..";

fn main() {
    let ok = workflow_composite::expand_steps(2, 3, 1, 3, 10);
    assert(ok.ok && ok.flat_steps == 5);

    let deep = workflow_composite::expand_steps(2, 3, 4, 3, 10);
    assert(!deep.ok && deep.rc == 2);
    assert(workflow_composite::composite_diagnostic(deep.rc) == "composite_nesting_depth_exceeded");
    print("E2E OK");
}
