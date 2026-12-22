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
    void addNeighbor(T neighbor){
        neighbors ~= neighbor;
    }
    void addForward(T neighbor){
        forward ~= neighbor;
    }
    void addBackward(T neighbor){
        backward ~= neighbor;   
    }
    bool hasNeighbor(T neighbor){
        foreach(n; neighbors){
            if(n == neighbor){
                return true;
            }
        }
        return false;
    }
}
