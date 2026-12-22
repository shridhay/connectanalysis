module app;

import std.stdio, std.typecons, std.json, std.csv;

struct App{
    string[] args;
    this(string[] args){
        this.args = args;
    }
}