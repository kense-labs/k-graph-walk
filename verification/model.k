import std;
import graph_walk from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var adj: bool[64] = [false; 64];
    adj[0 * 8 + 1] = true;
    adj[1 * 8 + 2] = true;
    var idx: i64 = 0;
    for start in -1..4 {
        for steps in -1..4 {
            let exp = start >= 0 && start < 3 && steps >= 0;
            let max_s = if exp { 2 - start } else { 0 };
            let wt = if exp { if steps < max_s { steps } else { max_s } } else { 0 };
            let we = if exp { start + wt } else { -1 };
            let r = graph_walk::walk_nodes(adj[..], 3, start, steps, 0);
            let post = if exp { r.rc == 0 && r.steps_taken == wt && r.end_node == we } else { r.rc > 0 && r.end_node == -1 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
