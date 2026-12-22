module graph;
import node, edge;
import std.stdio, std.typecons, std.json, std.csv;
import core.atomic : atomicOp;

struct Graph(T = ulong, W = ulong, bool directed = false, bool weighted = false, bool selfloops = false, bool multiedges = false){
    private shared static T nextId = 0;
    T id;
    T[][T] adj_list;
    T[][] adj_matrix;
    Edge!(T, W, bool, bool, bool)[] edges;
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

    void addEdge(T u, T v, W weight = 1, bool directed = directed, bool selfloops = selfloops, bool multiedges = multiedges) {
        if (!(selfloops) && (u == v)) {
            writeln("Self-loops are not allowed.");
            return;
        }
        edges ~= Edge!(T, W, directed, selfloops, multiedges)(u, v, weight, directed, selfloops, multiedges);
        adj_list[u] ~= v;
        adj_matrix[u][v] = weight;
        if(!nodes[u].hasNeighbor(v)){
            nodes[u].addNeighbor(v);
        }
        if (!directed){
            edges ~= Edge!(T, W, directed, selfloops, multiedges)(v, u, weight, directed, selfloops, multiedges);
            if(!nodes[v].hasNeighbor(u)){
                nodes[v].addNeighbor(u);
            }
            adj_list[v] ~= u;
            adj_matrix[v][u] = weight;
        }
    }
    T[] neighbors(T u) {return adj_list.get(u, []);}
}