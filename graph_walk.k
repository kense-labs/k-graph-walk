namespace graph_walk;

import std;
import .internal.graph_walk_core;

struct WalkResult {
    ok:          bool = false,
    rc:          i64  = 0,
    steps_taken: i64  = 0,
    end_node:    i64  = -1,
}

fn walk_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid start node or negative walk steps";
}

fn walk_nodes(adj: const bool[:], n: i64, start: i64, steps: i64, seed: i64) -> WalkResult {
    if n <= 0 || n > 8 || adj.len < 64 || start < 0 || start >= n || steps < 0 || seed < 0 {
        return WalkResult { ok: false, rc: 1, steps_taken: 0, end_node: -1 };
    }
    var cur = start;
    var taken: i64 = 0;
    for s in 0..steps {
        var deg: i64 = 0;
        for v in 0..n { if adj[cur * 8 + v] { deg += 1; } }
        if deg == 0 { break; }
        let pick = (seed + s) % deg;
        cur = graph_walk_core::nth_neighbor(adj, cur, n, pick);
        taken += 1;
    }
    return WalkResult { ok: true, rc: 0, steps_taken: taken, end_node: cur };
}
