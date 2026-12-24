module node;

import std.stdio, std.typecons;
import core.atomic : atomicOp;

struct Node(T = ulong){
    private shared static T nextId = 0;
    T[] neighbors, forward, backward;
    T data, id;
    this(T data){
        this.data = data;
        this.id = atomicOp!"+="(nextId, 1);
        nextId = atomicOp!"+="(nextId, 1);
    }
    void add_neighbor(T neighbor){
        neighbors ~= neighbor;
    }
    void add_forward(T neighbor){
        forward ~= neighbor;
    }
    void add_backward(T neighbor){
        backward ~= neighbor;   
    }
    bool has_neighbor(T neighbor){
        foreach(n; neighbors){
            if(n == neighbor){
                return true;
            }
        }
        return false;
    }
}
