module main;

/// Run with: 'dub'
/// You can run the Game Engine with dub -- "./assets/graph.json"

import std.stdio;
import core.stdc.stdlib;
import graph, app;

/// Entry point to program
void main(string[] args){
	if(args.length != 2){
		writeln("usage: dub -- \"./assets/graph.json\"");
		exit(1);
	} else {
		writeln("Starting with args:\n", args);
		App app = App(args);
	}
} 
