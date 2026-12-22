module graph;
import node, edge;
import std.stdio, std.typecons;
import core.atomic : atomicOp;

struct Graph(T = ulong, bool dir = false) {
    private shared static T nextId = 0;
    T id;
    T[][T] adj_list;
    T[][] adj_matrix;
    Edge!T[] edges;
    Node!T[] nodes;

    this(size_t n) {
        id = atomicOp!"+="(nextId, 1);
        nextId = atomicOp!"+="(nextId, 1);
        adj_matrix = new T[][](n, n);
        nodes = new Node!T[](n);
        for (size_t i = 0; i < n; i++) {
            nodes[i] = Node!(T)(i);
        }
    }

    void addEdge(T u, T v, T weight = 1) {
        edges ~= Edge!(T)(u, v, weight);
        adj_list[u] ~= v;
        adj_matrix[u][v] = weight;
        if (!dir){
            edges ~= Edge!(T)(v, u, weight);
            adj_list[v] ~= u;
            adj_matrix[v][u] = weight;
        }
    }
    T[] neighbors(T u) {return adj_list.get(u, []);}
}