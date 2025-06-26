module forma::Parser

import ParseTree;
import IO;
import forma::Syntax;

/*
 * We already provided the parser for the LaBouR language. The name of the function must be parseLaBouR.
 * This function receives as a parameter the path of the file to parse represented as a loc, and returns a parse tree
 * that represents the parsed program.
 */

 start[Forma] parseForma(loc filePath) {
    return parse(#start[Forma], readFile(filePath));
}
