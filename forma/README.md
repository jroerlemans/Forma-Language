
# How to transform .frm file to web prjects

In the rascal terminal type:

```
import forma::Plugin;
frmToWeb(|project://forma/src/forma/examples|);
```

This will transform all .frm files to web projects. A web project consists of an index.html and an additional js script. All web projects are placed in the output folder

# Open rascal terminal

Open the labour folder in vscode.

Press `Ctrl+Shift+p` and hit the option `Create Rascal Terminal`

# How to verify the syntax

Then run the following lines in the rascal terminal to verify if the `example.lbr` file has correct syntax
```
import ParseTree;
import forma::Syntax;
import forma::Parser;
myForma = parseForma(|project://forma/src/forma/examples/house.frm|);
```

If it returns the file contents of the `house.frm` file, then it does conform to the syntax.
If it returns a ParseError and a `ok` in red. Then the `house.frm` does not conform to the syntax.

# Misc (Types)
Types can be a bit confusing, since the same type is used in AST and in Syntax. Here's an example of how I run the functions.
```
start[Forma] myForma = parseForma(|project://forma/src/forma/examples/house.frm|); // parse the file
Forma myForma = myForma.top // convert the type to just Syntax::BoulderingWall
ast = load(myForma) // function accepts type Syntax::BoulderingWall
checkFormaConfiguration(ast) // function accepts type AST::BoulderingWall
```