module forma::Syntax

extend lang::std::Layout;

keyword MyKeywords = "random" | "when";
lexical Ident =  ([a-zA-Z][a-zA-Z0-9]*) !>> [a-zA-Z0-9] \ MyKeywords;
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

syntax Pos = pos: "(" Number x "," Number y")" | random: "random";
syntax NumberValue = val: Number | random: "random";
syntax StringValue = val: String | random: "random";

syntax Properties = "{" {Property ","}* "}";
syntax Property 
  = color: "color" "=" StringValue
  | radiusProp: "radius" "=" NumberValue
  | widthProp: "width" "=" Number width
  | heightProp: "height" "=" Number height
  | posProp: "pos" "=" Pos;

syntax Condition = condition: Target RelOp Expression;
syntax Target = target2: Ident "." Ident;

syntax Operator
  = eq: "=" 
  | addEq: "+=" 
  | subEq: "-=";

syntax Expression 
  = strExpr: String 
  | random: "random"
  | posExpr: Pos
  | intExpr: Number 
  | refExpr: Ident;

syntax RelOp
  = gt: "\>"
  | lt: "\<"
  | ge: "\>="
  | le: "\<="
  | eq: "=="
  | ne: "!=";