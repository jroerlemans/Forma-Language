# How to verify the syntax

Open the labour folder in vscode.

Press `Ctrl+Shift+p` and hit the option `Create Rascal Terminal`

Then run the following lines in the rascal terminal to verify if the `example.lbr` file has correct syntax
```
import ParseTree;
import forma::Syntax;
import forma::Parser;
myWall = parseForma(|project://forma/src/forma/examples/house.frm|);
```

If it returns a ParseError and a `ok` in red. Then the `example.lbr` does not conform to the syntax.
If it returns the file contents of the `example.lbr` file, then it does conform to the syntax.

# Types
Types can be a bit confusing, since the same type is used in AST and in Syntax. Here's an example of how I run the functions.
```
start[BoulderingWall] myWall = parseLaBouR(|project://labour/src/labour/examples/example.lbr|); // parse the file
BoulderingWall myWall = myWall.top // convert the type to just Syntax::BoulderingWall
ast = load(myWall) // function accepts type Syntax::BoulderingWall
checkBoulderWallConfiguration(ast) // function accepts type AST::BoulderingWall
```

# Questions
In this example can you refactor routes like volumes so that it looks a bit neater without hacing to call: wall.routes.routes?
In this examples Volumes looks more readable, since it is split over multiple lines. However in the tree you need to call wall.volumes.volumes, which is not very nice.

```
start syntax BoulderingWall = 
 boulderingWall: "bouldering_wall" Id name  "{" Volumes "," "routes" "[" Route+ routes "]" "}";

syntax Volumes =
 volumes: "volumes" "[" Volume+ volumes "]";
```