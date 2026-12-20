import std;
import workflow_composite from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for ps in 0..3 {
        for cs in 0..4 {
            for dep in 0..4 {
                let exp = ps > 0 && dep <= 2 && (ps + cs) <= 4;
                let r = workflow_composite::expand_steps(ps, cs, dep, 2, 4);
                let post = if exp { r.rc == 0 && r.flat_steps == ps + cs } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
