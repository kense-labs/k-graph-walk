namespace graph_walk_core;

import std;

inline fn nth_neighbor(adj: const bool[:], u: i64, n: i64, idx: i64) -> i64 {
    var k: i64 = 0;
    var res = u;
    for v in 0..n {
        if adj[u * 8 + v] {
            if k == idx { res = v; break; }
            k += 1;
        }
    }
    return res;
}
