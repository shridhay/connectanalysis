module graph;
import node;
import std.stdio;

struct Graph(NodeT = int, bool directed = false) {
    NodeT[][NodeT] adj;

    void addEdge(NodeT u, NodeT v) {
        adj[u] ~= v;
        if (!directed) adj[v] ~= u;
    }

    auto neighbors(NodeT u) { return adj.get(u, []); }
}
