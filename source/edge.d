module edge;

import std.stdio, std.typecons;
import core.atomic : atomicOp;

struct Edge(T = ulong, W = ulong, bool directed = false, bool selfloops = false, bool multiedges = false){
    T from, to, id;
    W weight;
    private shared static T nextId = 0;
    this(T from, T to, W weight = 1, bool directed = directed, bool selfloops = selfloops, bool multiedges = multiedges){
        this.from = from;
        this.to = to;
        this.weight = weight;
        this.id = atomicOp!"+="(nextId, 1);
        nextId = atomicOp!"+="(nextId, 1);
    }
}

struct Diedge(T = ulong, W = ulong, bool directed = true, bool selfloops = false, bool multiedges = false){
    T from, to, id;
    W weight;
    private shared static T nextId = 0;
    this(T from, T to, W weight = 1, bool directed = directed, bool selfloops = selfloops, bool multiedges = multiedges){
        this.from = from;
        this.to = to;
        this.weight = weight;
        this.id = atomicOp!"+="(nextId, 1);
        nextId = atomicOp!"+="(nextId, 1);
    }
}

struct Multiedge(T = ulong, W = ulong, bool directed = false, bool selfloops = false, bool multiedges = true){
    T from, to, id;
    W weight;
    private shared static T nextId = 0;
    this(T from, T to, W weight = 1, bool directed = directed, bool selfloops = selfloops, bool multiedges = multiedges){
        this.from = from;
        this.to = to;
        this.weight = weight;
        this.id = atomicOp!"+="(nextId, 1);
        nextId = atomicOp!"+="(nextId, 1);
    }
}

struct Multidiedge(T = ulong, W = ulong, bool directed = true, bool selfloops = false, bool multiedges = true){
    T from, to, id;
    W weight;
    private shared static T nextId = 0;
    this(T from, T to, W weight = 1, bool directed = directed, bool selfloops = selfloops, bool multiedges = multiedges){
        this.from = from;
        this.to = to;
        this.weight = weight;
        this.id = atomicOp!"+="(nextId, 1);
        nextId = atomicOp!"+="(nextId, 1);
    }
}