module forma::CodeGen

import forma::AST;
import IO;
import List;
import String;

str generate(Forma forma) {
    init = generateSVGWrapper();

     // Generate SVG elements for draw statements
    map[str, tuple[str shape,  list[Property] props]] shapes = ();    // shape name → generated JS code
    map[str, tuple[str shape, int amount]] repeats = ();  // repeat name → (shape name, amount)
    map[str, tuple[int width, int height]] triangleDims = ();
    str svgElements = "";
    str drawElements = "";
    str copyElements = "";
    str rules = "";
    str conditionalRules = "";
    for (stmt <- forma.stmts) {
        switch (stmt) {
            case circle(name, props): {
                str code = generateCircle(name, props);
                svgElements += code;
                shapes[name] = <"circle", props>;  // changed to just a set, no lookup needed.
            }
            case rectangle(name, props): {
                str code = generateRectangle(name, props);
                svgElements += code;
                shapes[name] = <"rect", props>;  // changed to just a set, no lookup needed.
            }
            case triangle(name, props): {
                <code, w, h> = generateTriangle(name, props);
                svgElements += code;
                shapes[name] = <"triangle", props>;
                triangleDims[name] = <w,h>;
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
                            <w, h> = triangleDims[from];
                            copyElements += "const " + t + " = " + from + ".cloneNode(true);\n";
                            copyElements += "let <t>_px = Math.floor(getRandomNum(50, 450));\n";
                            copyElements += "let <t>_py = Math.floor(getRandomNum(50, 450));\n";
                            copyElements += "let <t>_x2 = <t>_px + " + "<w>" + ";\n";
                            copyElements += "let <t>_y2 = <t>_py;\n";
                            copyElements += "let <t>_x3 = (<t>_px + <t>_x2) / 2;\n";
                            copyElements += "let <t>_y3 = <t>_py - " + "<h>" + ";\n";
                            copyElements += t + ".setAttribute(\"points\", `${<t>_px},${<t>_py} ${<t>_x2},${<t>_y2} ${<t>_x3},${<t>_y3}`)\n";

                            triangleDims[t] = triangleDims[from];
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
                    if (shapes[base].shape == "triangle") {
                        <w, h> = triangleDims[base];
                        for (i <- [0..amount]) {
                            str inst = "<name>_<i>";
                            drawElements += "const " + inst + " = " + base + ".cloneNode(true);\n";
                            drawElements += "let <inst>_px = Math.floor(getRandomNum(50, 450));\n";
                            drawElements += "let <inst>_py = Math.floor(getRandomNum(50, 450));\n";
                            drawElements += "let <inst>_x2 = <inst>_px + " + "<w>" + ";\n";
                            drawElements += "let <inst>_y2 = <inst>_py;\n";
                            drawElements += "let <inst>_x3 = (<inst>_px + <inst>_x2) / 2;\n";
                            drawElements += "let <inst>_y3 = <inst>_py - " + "<h>" + ";\n";
                            drawElements += inst + ".setAttribute(\"points\", `${<inst>_px},${<inst>_py} ${<inst>_x2},${<inst>_y2} ${<inst>_x3},${<inst>_y3}`)\n";
                            drawElements += "svg.appendChild(" + inst + ");\n";
                        }
                    } else {
                        drawElements += "<name> = [];\n";
                        for (i <- [0..amount]) {
                            drawElements += "<name>.push(new Generator<base>())\n";
                        }

                        // Add all elemants from the repeat statement, to the generator array
                        drawElements += "<base>.push(...<name>);\n";
                    }
                }
                else {
                    drawElements += "// unknown reference: " + name + "\n";
                }
                //drawElements += "svg.appendChild(" + name + ")\n";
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
                case "x": newValue = "<obj>[i].get<field>() + <evalExpression(e)>";
                case "y": newValue = "<obj>[i].get<field>() + <evalExpression(e)>";
                case "radius": newValue = "<obj>[i].get<field>() + <evalExpression(e)>";
            }
        } else {
            switch (field) {
                case "pos": newValue = "<obj>[i].get<field>().sub(<evalExpression(e)>)";
                case "x": newValue = "<obj>[i].get<field>() - <evalExpression(e)>";
                case "y": newValue = "<obj>[i].get<field>() - <evalExpression(e)>";
                case "radius": newValue = "<obj>[i].get<field>() - <evalExpression(e)>";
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
    'function getRandomColor() {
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

str generateCircle(str name, list[Property] props) {
    defaultPos = 250; // TODO: Hardcoded value should be middle of the canvas
    radius = "110";
    circlePos = "new Pos(<250>, <250>)";
    xPos = defaultPos;
    yPos = defaultPos;
    fill = "blue";
    for (p <- props) {
        switch (p) {
            case color(c): {
                switch (c) {
                    case "random": {
                        fill = "\"random\"";
                    }
                    default: {
                        fill = c;
                    }
                }
            }
            case radiusProp(r): {
                switch (r) {
                    case "random": {
                        radius ="\"random\"";
                    }
                    default: {
                        radius = r;
                    }
                }
            }
            case posProp(pos): {
                circlePos = evalPos(pos);
            }
        }
    }

    result = "
    'class Generator<name> {
    ";
    result += "
    '   constructor() {
    '       this.svg = document.createElementNS(svgNS, \"circle\")
    '       svg.appendChild(this.svg)
    '       this.setcolor(<fill>)
    '       this.setpos(<circlePos>)
    '       this.setradius(<radius>)
    '   }
    "; 

    result += "
    '   setcolor(color) {
    '       this.color = color ===  \"random\" ? getRandomColor() : color
    '       this.svg.setAttribute(\"fill\", this.color)
    '   }
    '   getcolor() {
    '       return this.color; 
    '   }
    ";
    result += "
    '   setradius(radius) {
    '       this.radius = radius === \"random\" ? getRandomNum(1, 30) : radius
    '       this.svg.setAttribute(\"r\", this.radius)
    '   }
    '   getradius() {
    '       return this.radius;
    '   }
    ";
    result += "
    '   setpos(pos) {
    '       this.pos = pos
    '       if (this.pos === \"random\") {
    '           this.pos = getRandomPos();
    '           this.svg.setAttribute(\"cx\", this.pos.x)
    '           this.svg.setAttribute(\"cy\", this.pos.y)
    '       } else {
    '           this.svg.setAttribute(\"cx\", this.pos.x)
    '           this.svg.setAttribute(\"cy\", this.pos.y)
    '       }
    '   }
    '   getpos() {
    '       return this.pos;
    '   }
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
    result += "
    '   create() {
    '       svg.appendChild(this.svg)
    '   }
    ";
    result += "
    '}
    '<name> = []
    ";
    return result;
}

str generateRectangle(str name, list[Property] props) {
    result = "const " + name +  " = document.createElementNS(svgNS, \"rect\")\n";
    defaultPos = 250; // TODO: Hardcoded value should be middle of the canvas
    width = 10;
    height = 10;
    xPos = defaultPos;
    yPos = defaultPos;
    fill = "blue";
    for (p <- props) {
        switch (p) {
            case color(c): {
                switch (c) {
                    case "random": {
                        fill = "\"random\"";
                    }
                    default: {
                        fill = c;
                    }
                }
            }
            case widthProp(w): width = toInt(w);
            case heightProp(h): height = toInt(h);
            case posProp(pos): {
                switch (pos) {
                    case pos(str x, str y): {
                        result += name + ".setAttribute(\"x\", " +  "<x>" + ")\n";
                        result += name + ".setAttribute(\"y\", " +  "<y>" + ")\n";
                    }
                    case random(): {
                        result += name + ".setAttribute(\"x\", getRandomNum(100, 400))\n";
                        result += name + ".setAttribute(\"y\", getRandomNum(100, 400))\n";
                    }
                }

            }
        }
    }
    result += name + ".setAttribute(\"fill\", " + fill + ")\n";
    result += name + ".setAttribute(\"width\", " +  "<width>" + ")\n";
    result += name + ".setAttribute(\"height\", " +  "<height>" + ")\n";
    //result += name + ".setAttribute(\"cx\", " +  "<xPos>" + ")\n";
    //result += name + ".setAttribute(\"cy\", " +  "<yPos>" + ")\n";
    return result;
}

tuple[str code, int width, int height] generateTriangle(str name, list[Property] props) {
    result = "const " + name +  " = document.createElementNS(svgNS, \"polygon\")\n";
    x1 = 10;
    y1 = 10;
    x2 = 10;
    y2 = 20;
    x3 = 20;
    y3 = 20;
    width = 10;
    height = 10;
    fill = "blue";
    for (p <- props) {
        switch (p) {
            case color(c): {
                switch (c) {
                    case "random": {
                        fill = "\"random\"";
                    }
                    default: {
                        fill = c;
                    }
                }
            }
            case widthProp(w): width = toInt(w);
            case heightProp(h): height = toInt(h);
            case posProp(pos): {
                switch (pos) {
                    case pos(str x, str y): {
                        x1 = toInt(x);
                        y1 = toInt(y);
                        x2 = x1 + width;
                        y2 = y1;
                        x3 = (x1 + x2) / 2;
                        y3 = y1 - height;
                        result += name + ".setAttribute(\"points\", " +  "\"<x1>,<y1> <x2>,<y2> <x3>,<y3>\"" + ")\n";
                    }
                    case random(): {
                        result += "let px = Math.floor(getRandomNum(50, 450))\n";
                        result += "let py = Math.floor(getRandomNum(50, 450))\n";
                        result += "let x2 = px + " + "<width>" + "\n";
                        result += "let y2 = py\n";
                        result += "let x3 = (px + x2) / 2\n";
                        result += "let y3 = py - " + "<height>" + "\n";
                        result += name + ".setAttribute(\"points\", `${px},${py} ${x2},${y2} ${x3},${y3}`)\n";
                    }
                }

            }
        }
    }
    result += name + ".setAttribute(\"fill\", " + fill + ")\n";
    //result += name + ".setAttribute(\"cx\", " +  "<xPos>" + ")\n";
    //result += name + ".setAttribute(\"cy\", " +  "<yPos>" + ")\n";
    return <result, width, height>;
}

str generateCopy(str t, str from, str shape, map[str, tuple[int width, int height]] triangles) {
    result = "";
    result += "const " + t + " = " + from + ".cloneNode(true);\n";
    result += t + ".setAttribute(\"cx\", getRandomNum(50, 450));\n";
    result += t + ".setAttribute(\"cy\", getRandomNum(50, 450));\n";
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