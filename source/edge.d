module edge;

import std.stdio;
import core.atomic : atomicOp;

struct Edge(T = ulong){
    T from, to, weight, id;
    private shared static T nextId = 0;
    this(T from, T to, T weight = 1){
        this.from = from;
        this.to = to;
        this.weight = weight;
        this.id = atomicOp!"+="(nextId, 1);
        nextId = atomicOp!"+="(nextId, 1);
    }
}