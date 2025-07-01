module forma::AST
extend lang::std::Id;

/*
 * Define the Abstract Syntax for LaBouR
 * - Hint: make sure there is an almost one-to-one correspondence with the grammar in Syntax.rsc
 */

data Forma = forma(list[Statement] stmts);

data Statement
  = circle(str name, list[Property] props)
  | rectangle(str name, list[Property] props)
  | draw(str name)
  | repeat(int times, str name)
  | rule();

data Pos 
  = pos(str x, str y)
  | random();

data Property
  = color(str color)
  | radiusProp(str rad)
  | posProp(Pos pos)
  ;