module forma::AST
extend lang::std::Id;

import Prelude;

/*
 * Define the Abstract Syntax for LaBouR
 * - Hint: make sure there is an almost one-to-one correspondence with the grammar in Syntax.rsc
 */

data Forma = forma(list[Statement] stmts);

data Statement
  = circle(str name, list[Property] props)
  | rectangle(str name, list[Property] props)
  | triangle(str name, list[Property] props)
  | draw(str name)
  | repeat(str name, list[RepeatField] fields)
  | rule(Target target, str op, Expression exp, Condition condition)
  | ruleUni(Target target, str op, Expression exp)
  | copy(str from, list[str] to);

data Pos 
  = pos(str x, str y)
  | random();

data Property
  = color(str color)
  | radiusProp(str rad)
  | widthProp(str w)
  | heightProp(str h)
  | posProp(Pos pos);

data RepeatField 
  = shapeField(str shape) 
  | amountField(str amount);

data Target
  = target2(str base, str field)
  | target3(str base, str field, str subfield);

data Expression
  = strExpr(str val)
  | intExpr(str val)
  | refExpr(str name)
  | random();

data Condition = condition(Target left, str op, Expression right);