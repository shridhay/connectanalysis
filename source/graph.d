module graph;
import node;
import std.stdio;

struct Graph(Node = int, bool directed = false) {
    Node[][NodeT] adj;

    void addEdge(NodeT u, NodeT v) {
        adj[u] ~= v;
        if (!directed) adj[v] ~= u;
    }

    auto neighbors(Node u) { return adj.get(u, []); }
}
