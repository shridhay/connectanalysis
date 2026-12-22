module app;

/// Run with: 'dub'
/// You can run the Game Engine with dub -- "./assets/game.json"

import std.stdio;
import core.stdc.stdlib;
import graph;

/// Entry point to program
void main(string[] args){
	
	/**
	*	The reason I designed it this way is so a game player could hypothetically have more than one game instance 
	*	(more than one game.json file) and be able to run each game instance separately instead of having one that is 
	*	“hard-coded” into the game instead.
	*/

	if(args.length != 2){
		writeln("usage: dub -- \"./assets/graph.json\"");
		exit(1);
	} else {
		writeln("Starting with args:\n", args);
		Graph!(ulong, false) graph = Graph!(ulong, false)(4);
		graph.addEdge(1, 2, 1);





	}
} 
