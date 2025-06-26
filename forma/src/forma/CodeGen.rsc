module forma::CodeGen

import forma::AST;
import IO;
import List;
import String;

str generate(Forma forma) {
    return generateDummyScene();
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