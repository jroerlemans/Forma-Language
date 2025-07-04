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
// lexical Number = [0-9]+;
lexical Ident =  [a-zA-Z][a-zA-Z0-9]* !>> [a-zA-Z0-9];
lexical Random = "random";
lexical String = "\"" ![\"]* "\"";
syntax Number = [0-9]+;

start syntax Forma = forma: {Statement ";"}+ stmts ";";
syntax Statement 
  = circle: "Circle" Ident name Properties
  | rectangle: "Rectangle" Ident name Properties
  | triangle: "Triangle" Ident name Properties
  | draw: "draw" Ident name
  | repeat: "Repeat" Ident name "{" RepeatFields "}"
  | rule: "Rule" Target Operator Expression "when" Condition
  | ruleUni: "Rule" Target Operator Expression
  | copy: "Copy" Ident name "as" "[" {Ident ","}* "]";

syntax RepeatFields = {RepeatField ","}*;

syntax RepeatField 
  = shapeField: "shape" "=" Ident
  | amountField: "amount" "=" Number;

//syntax Repeat = "repeat" Number times Ident name;
syntax Rule = "rule";
syntax Pos = pos: "(" Number x "," Number y")" | random: "random";
syntax Draw = "draw" Ident name;
syntax Properties = "{" {Property ","}* "}";
syntax NumberValue = val: Number | random: "random";
syntax StringValue = val: String | random: "random";
syntax Property 
  = color: "color" "=" StringValue
  | radiusProp: "radius" "=" NumberValue // For some stupid reason this cannot be named radius
  | widthProp: "width" "=" Number width
  | heightProp: "height" "=" Number height
  | posProp: "pos" "=" Pos;

syntax Target
  = target2: Ident "." Ident               // e.g. house.color
  | target3: Ident "." Ident "." Ident;    // e.g. house.pos.x

syntax Operator 
  = eq: "=" 
  | addEq: "+=" 
  | subEq: "-=";

syntax Expression 
  = strExpr: String 
  | intExpr: Number 
  | refExpr: Ident
  | random: Random;

syntax Condition = condition: Target RelOp Expression;

syntax RelOp
  = gt: "\>"
  | lt: "\<"
  | ge: "\>="
  | le: "\<="
  | eq: "=="
  | ne: "!=";