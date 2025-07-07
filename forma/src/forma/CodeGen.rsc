module forma::CodeGen

import forma::AST;
import IO;
import List;
import String;

str generateDummyScene() {
    return "
    'const svg = document.getElementById(\"canvas\");
    'const svgNS = \"http://www.w3.org/2000/svg\";
    'svg.setAttribute(\"viewBox\", \"0 0 500 500\");

    'const circle = document.createElementNS(svgNS, \"circle\");
    'circle.setAttribute(\"cx\", 50);
    'circle.setAttribute(\"cy\", 50);
    'circle.setAttribute(\"r\", 50);
    'circle.setAttribute(\"fill\", \"blue\");

    svg.appendChild(circle);
    ";
}

str generate(Forma forma) {
    init = generateSVGWrapper();

     // Generate SVG elements for draw statements
    map[str, tuple[str shape,  list[Property] props]] shapes = ();    // shape name → generated JS code
    map[str, tuple[str shape, int amount]] repeats = ();  // repeat name → (shape name, amount)
    str svgElements = "";
    str drawElements = "";
    str copyElements = "";
    str rules = "";
    str conditionalRules = "";
    for (stmt <- forma.stmts) {
        switch (stmt) {
            case circle(name, props): {
                svgElements += generateCircle(name, props);;
                shapes[name] = <"circle", props>;
            }
            case rectangle(name, props): {
                svgElements += generateRectangle(name, props);;
                shapes[name] = <"rect", props>;
            }
            case triangle(name, props): {
                svgElements += generateTriangle(name, props);;
                shapes[name] = <"triangle", props>;
            }
            case repeat(name, fields): {
                str base = "";
                int amount = 1;
                for (f <- fields) {
                    switch (f) {
                        case shapeField(s): base = s;
                        case amountField(a): amount = toInt(a);
                    }
                }
                repeats[name] = <base, amount>;
            }
            case copy(from, destList): {
                if (from in shapes) {
                    for (i <- index(destList)) {
                        str t = destList[i];
                        if (shapes[from].shape == "triangle") {
                            svgElements += generateTriangle(t, shapes[from].props);
                        } else if (shapes[from].shape == "rectangle") {
                            svgElements += generateRectangle(t, shapes[from].props);
                        } else {
                            svgElements += generateCircle(t, shapes[from].props);
                        }
                        shapes[t] = shapes[from];
                    }
                } else if (from in repeats) {
                    for (i <- index(destList)) {
                        str t = destList[i];
                        repeats[t] = repeats[from];
                    }
                } else {
                    copyElements += "// Cannot copy unknown shape: " + from + "\n";
                }
            }
            case draw(name): {
                if (name in shapes) {
                    drawElements += "<name>.push(new Generator<name>())\n";
                }
                else if (name in repeats) {
                    <base, amount> = repeats[name];
                    drawElements += "<name> = [];\n";
                    drawElements += "for (let i=0; i \< <amount>; i++) {<name>.push(new Generator<base>());}\n";
                    // Add all elemants from the repeat statement, to the generator array
                    drawElements += "<base>.push(...<name>);\n";
                }
                else {
                    drawElements += "// unknown reference: " + name + "\n";
                }
            }
            case rule(t, op, e, c): {
                conditionalRules += generateConditionalRule(t, op, e, c);
            }
            case ruleUni(t, op, e): {
                rules += generateUnconditionalRule(t, op, e);
            }
        }
    }
    return init + generatePosClass() + svgElements + copyElements + drawElements + generateAnimation(rules, conditionalRules);
}

str generateAnimation(str rules, str conditionalRules) {
    return "
    'fps = 60;
    'fpsInterval = 1000 / fps;
    'then = window.performance.now();
    'startTime = then;
    'function animate() {
    '   requestAnimationFrame(animate);
    '   now = window.performance.now();
    '   elapsed = now - then;
    '   if (elapsed \> fpsInterval) {
    '       then = now - (elapsed % fpsInterval);
    '       // Rules
    '       <rules>
    '
    '       // Conditional rules
    '       <conditionalRules>
    '   }
    '
    '}
    'animate();
    ";
}

str generateUnconditionalRule(Target t, str op, Expression e) {
    <obj, field, subfield> = getTargetObject(t);

    return 
    "for (i=0; i \< <obj>.length; i++) {
    '   <generateRuleUpdate(t, op, e)>;
    '}";
}

str generateConditionalRule(Target t, str op, Expression e, Condition c) {
    <obj, field, subfield> = getTargetObject(c.left);
    return 
    "for (i=0; i \< <obj>.length; i++) {
    '   if (<obj>[i].get<field>() <c.op> <evalExpression(c.right)>) {
    '       <generateRuleUpdate(t, op, e)>
    '   }
    '}
    ";
}

str generateRuleUpdate(Target t, str op, Expression e) {
    <obj, field, subfield> = getTargetObject(t);

    // TODO create an ast check that verifies whether the expression corresponds to the field 
    // i.e. color cannot be a number
    str newValue = "";
    if (e is random) {
        newValue = "\"random\"";
    } else {
        // logic below looks complicated. But since position is a class and in js there is no operation overloading, we cant simply use the operator string and need to make a distinction here.
        if (op == "=") {
            newValue = "<evalExpression(e)>";
        } else if (op == "+=") {
            switch (field) {
                case "pos": newValue = "<obj>[i].get<field>().add(<evalExpression(e)>)";
                default : newValue = "<obj>[i].get<field>() + <evalExpression(e)>";
            }
        } else {
            switch (field) {
                case "pos": newValue = "<obj>[i].get<field>().sub(<evalExpression(e)>)";
                default : newValue = "<obj>[i].get<field>() - <evalExpression(e)>";
            }
        }
    }

    return "    <obj>[i].set<field>(<newValue>);";
}

str evalExpression(Expression e) {
    switch (e) {
        case intExpr(val): return  "<val>";
        case strExpr(val): return  "<val>";
        case refExpr(val): return  "<val>";
        case posExpr(pos): return  evalPos(pos);
        case random(): return  "\"random\"";
        default: throw "Expression could not be evaluated";
    }
}


tuple[str base, str field, str subfield] getTargetObject(Target t) {
    switch (t) {
        case target2(str base, str field): return <base, field, "null">;
        default: return <"error", "error", "error">;
    }
}

str generateSVGWrapper() {
    return 
    "const svg = document.getElementById(\"canvas\");
    'const svgNS = \"http://www.w3.org/2000/svg\";
    'WIDTH = 500;
    'HEIGHT = 500;
    'function getRandomNum(min, max) {
    '   return Math.random() * (max - min) + min;
    '}
    'function getRandomPos() {
    '   return new Pos(getRandomNum(0, WIDTH), getRandomNum(0, HEIGHT));
    '}
    'function getRandomsmall() {
    '   return getRandomNum(0, 30);
    '}
    'function getRandomcolor() {
    '  var letters = \"0123456789ABCDEF\";
    '  var color = \"#\";
    '  for (var i = 0; i \< 6; i++) {
    '    color += letters[Math.floor(Math.random() * 16)];
    '  }
    '  return color;
    '}
    'svg.setAttribute(\"viewBox\", \"0 0 500 500\");\n";
}
str generatePosClass() {
    return "
    'class Pos {
    '   constructor(x, y) {
    '       this.x = x
    '       this.y = y
    '   }   
    '
    '   add(pos) {
    '       return new Pos(this.x + pos.x, this.y + pos.y);
    '   }
    '   sub(pos) {
    '       return new Pos(this.x - pos.x, this.y - pos.y);
    '   }
    '}
    ";
}


str generateCircle(str name, list[Property] props) {
    defaultPos = 250; // TODO: Hardcoded value should be middle of the canvas
    radius = "110";
    circlePos = "new Pos(<250>, <250>)";
    xPos = defaultPos;
    yPos = defaultPos;
    fill = "blue";
    for (p <- props) {
        switch (p) {
            case color(c): fill = evalColor(c);
            case radiusProp(r): radius = evalRadius(r);
            case posProp(pos): circlePos = evalPos(pos);
        }
    }

    result = "\nclass Generator<name> {";
    result += "
    '   constructor() {
    '       this.svg = document.createElementNS(svgNS, \"circle\")
    '       svg.appendChild(this.svg)
    '       this.setcolor(<fill>)
    '       this.setpos(<circlePos>)
    '       this.setradius(<radius>)
    '   }
    "; 

    result += getEncapsulation("color", "fill");
    result += getEncapsulation("radius", "r");
    result += getPosEncapsulation("cx", "cy");
    result += "\n}\n<name> = [];\n";
    return result;
}

str generateRectangle(str name, list[Property] props) {
    width = 10;
    height = 10;
    shapePos = "new Pos(<250>, <250>)";
    fill = "blue";
    for (p <- props) {
        switch (p) {
            case color(c): fill = evalColor(c);
            case widthProp(w): width = toInt(w);
            case heightProp(h): height = toInt(h);
            case posProp(pos): shapePos = evalPos(pos);
        }
    }

    result = "\nclass Generator<name> {";
    result += "
    '   constructor() {
    '       this.svg = document.createElementNS(svgNS, \"rect\")
    '       svg.appendChild(this.svg)
    '       this.setcolor(<fill>)
    '       this.width  = <width>;
    '       this.svg.setAttribute(\"width\", this.width)
    '       this.height = <height>;
    '       this.svg.setAttribute(\"height\", this.height)
    '       this.setpos(<shapePos>)
    '   }
    "; 

    result += getEncapsulation("color", "fill");
    result += "
    '   setwidth(width) {
    '       this.width = width;
    '       this.svg.setAttribute(\"width\", this.width)
    '       this.setpos(this.pos);
    '   }
    '   getwidth() {
    '       return this.width;
    '   }
    ";
    result += "
    '   setheight(height) {
    '       this.height = height;
    '       this.svg.setAttribute(\"height\", this.height)
    '       this.setpos(this.pos);
    '   }
    '   getheight() {
    '       return this.height;
    '   }
    ";
    result += "
    '   setpos(pos) {
    '       this.pos = pos
    '       if (this.pos === \"random\") {
    '           this.pos = getRandomPos();
    '       } 
    '       this.svg.setAttribute(\"x\", this.pos.x - (this.width/2))
    '       this.svg.setAttribute(\"y\", this.pos.y - (this.height/2))
    '       
    '   }
    '   getpos() {
    '       return this.pos;
    '   }
    ";
    // result += getPosEncapsulation("x", "y");
    result += "\n}\n<name> = [];\n";

    return result;
}

str generateTriangle(str name, list[Property] props) {
    width = 10;
    height = 10;
    shapePos = "new Pos(<250>, <250>)";
    fill = "blue";
    for (p <- props) {
        switch (p) {
            case color(c): fill = evalColor(c);
            case widthProp(w): width = toInt(w);
            case heightProp(h): height = toInt(h);
            case posProp(pos): shapePos = evalPos(pos);
        }
    }

    result = "\nclass Generator<name> {";
    result += "
    '   constructor() {
    '       this.svg = document.createElementNS(svgNS, \"polygon\")
    '       svg.appendChild(this.svg)
    '       this.setcolor(<fill>)
    '       this.width = <width>
    '       this.height = <height>
    '       this.setpos(<shapePos>)
    '   }
    "; 

    result += getEncapsulation("color", "fill");
    result += "
    '   setwidth(width) {
    '       this.width = width;
    '       this.setpos(this.pos);
    '   }
    '   getwidth() {
    '       return this.width;
    '   }
    ";
    result += "
    '   setheight(height) {
    '       this.height = height;
    '       this.setpos(this.pos);
    '   }
    '   getheight() {
    '       return this.height;
    '   }
    ";
    result += "
    '   setpos(pos) {
    '       this.pos = pos
    '       if (this.pos === \"random\") {
    '           this.pos = getRandomPos();
    '       }
    '       const x1 = this.pos.x - (this.width / 2);
    '       const y1 = this.pos.y + (this.height / 2);
    '       const x2 = this.pos.x + (this.width / 2);
    '       const y2 = y1;
    '       const x3 = (x1 + x2) / 2;
    '       const y3 = y1 - this.height;
    '       this.svg.setAttribute(\"points\", " +  "`${x1}, ${y1} ${x2},${y2} ${x3},${y3}`" + ");
    '   }
    '   getpos() {
    '       return this.pos;
    '   }
    ";
    result += getXYEncapsulation();
    result += "\n}\n<name> = [];\n";
    return result;
}

str evalPos(pos) {
    switch (pos) {
        case pos(str x, str y): {
            return "new Pos(<x>, <y>)";
        }
        case random(): {
            return "\"random\"";
        }
    }
    return "\"random\"";
}
value evalColor(c) {
    switch (c) {
        case "random": {
            return "\"random\"";
        }
        default: {
            return c;
        }
    }
}
value evalRadius(r) {
    switch (r) {
        case "random": {
            return "\"random\"";
        }
        default: {
            return r;
        }
    }
}
str getEncapsulation(str fieldname, str svgTag) {
    rnd = fieldname == "color" ? "color" : "small";
    return "
    '   set<fieldname>(<fieldname>) {
    '       this.<fieldname> = <fieldname> ===  \"random\" ? getRandom<rnd>() : <fieldname>
    '       this.svg.setAttribute(\"<svgTag>\", this.<fieldname>)
    '   }
    '   get<fieldname>() {
    '       return this.<fieldname>; 
    '   }
    ";
}
str getXYEncapsulation() {
    return "
    '   setx(val) {
    '       this.setpos(new Pos(val, this.pos.y))
    '   }
    '   getx() {
    '       return this.pos.x
    '   }
    '   sety(val) {
    '       this.setpos(new Pos(this.pos.x, val))
    '   }
    '   gety() {
    '       return this.pos.y
    '   }
    ";
}
str getPosEncapsulation(str xTag, str yTag) {
    result = "
    '   setpos(pos) {
    '       this.pos = pos
    '       if (this.pos === \"random\") {
    '           this.pos = getRandomPos();
    '           this.svg.setAttribute(\"<xTag>\", this.pos.x)
    '           this.svg.setAttribute(\"<yTag>\", this.pos.y)
    '       } else {
    '           this.svg.setAttribute(\"<xTag>\", this.pos.x)
    '           this.svg.setAttribute(\"<yTag>\", this.pos.y)
    '       }
    '   }
    '   getpos() {
    '       return this.pos;
    '   }
    ";
    result += getXYEncapsulation();
    return result;
}

str generateHTML(str scriptName) {
    return "
    '\<!DOCTYPE html\>
    '\<html lang=\"en\" \>
    '   \<head\>
    '   \<meta charset=\"UTF-8\"\>  
    '\<title\>Forma\</title\>
    '  \<style\>  
    '    * {
    '        margin: 0;  
    '        padding: 0;
    '        box-sizing: border-box;
    '    }  
    '    html, body {
    '      background: #f0f0f0;
    '      height: 100vh;
    '      width: 100vw;  
    '      display: flex;
    '      justify-content: center;
    '      align-items: center;
    '    }  
    '  
    '    svg {
    '      max-width: 100%;  
    '      max-height: 100%;
    '      border: 0.2rem solid black;
    '      border-radius: 1rem;
    '      background: white;
    '    }  
    '  \</style\>  
    '\</head\>  
    '\<body\>  
    '    \<svg id=\"canvas\" viewBox=\"0 0 100 100\" preserveAspectRatio=\"xMidYMid meet\" xmlns=\"http://www.w3.org/2000/svg\"\>\</svg\>  
    '    \<script src=\"" + scriptName + ".js\"\>\</script\>  
    '\</body\>  
    '\</html\>
    ";
}