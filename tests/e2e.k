import std;
import graph_walk from "..";

fn main() {
    var adj: bool[64] = [false; 64];
    adj[0 * 8 + 1] = true; adj[1 * 8 + 2] = true;
    let r = graph_walk::walk_nodes(adj[..], 3, 0, 5, 0);
    assert(r.ok && r.steps_taken == 2 && r.end_node == 2);

    let bad = graph_walk::walk_nodes(adj[..], 3, 5, 2, 0);
    assert(!bad.ok && bad.rc == 1);
    assert(graph_walk::walk_diagnostic(bad.rc) == "invalid start node or negative walk steps");
    // edge coverage
    let r0 = graph_walk::walk_nodes(adj[..], 3, 2, 3, 0);
    assert(r0.ok && r0.steps_taken == 0 && r0.end_node == 2);
    print("E2E OK");
}
