module forma::Syntax

extend lang::std::Layout;

/*
 * Define a concrete syntax for LaBouR. The language's specification is available in the PDF (Section 2)
 */

/*
 * Note, the Server expects the language base to be called BoulderingWall.
 * You are free to change this name, but if you do so, make sure to change everywhere else to make sure the
 * plugin works accordingly.
 */
lexical Number = [0-9]+;
lexical Ident =  [a-zA-Z][a-zA-Z0-9]* !>> [a-zA-Z0-9];
lexical Random = "random";
lexical String = "\"" ![\"]* "\"";

start syntax Forma = forma: {Statement ";"}+ stmts ";";
syntax Statement 
  = circle: "Circle" Ident name Properties
  | rectangle: "Rectangle" Ident name Properties
  | draw: "draw" Ident name
  | repeat: Repeat 
  | rule: Rule;
syntax Repeat = "repeat" Number times Ident name;
syntax Rule = "rule";

syntax Draw = "draw" Ident name;
// syntax Pos = "(" Number x "," Number y")";
syntax Properties = "{" {Property ","}* "}";
syntax Property 
  = color: "color" "=" String color
  ;