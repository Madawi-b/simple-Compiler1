Simple Compiler
A compiler written in Python that translates a simple expression language into an intermediate language (IL) and then into machine code.
مترجم مكتوب بلغة Python يحوّل لغة بسيطة إلى كود وسيط (IL) ثم إلى كود آلة.
Features
Lexical analysis (Lexer)
Syntax analysis (recursive-descent Parser)
Symbol table
Error reporting
Intermediate code generation (file.il) and machine code output (file.obj)
Project Structure
File Purpose
main.py Entry point: opens output files and runs the front end
lexer.py Splits source code into tokens
parser.py Checks the grammar and drives code generation
symbol.py Symbol table (variables and declarations)
emitter.py Writes IL and machine code to output files
error.py Reports compilation errors
How It Works
Source (.exp) → Lexer → Parser → Emitter → file.il (IL) + file.obj (machine code)
Code generation happens during parsing (syntax-directed translation).
Example
Input (file.exp):
[paste the contents of file.exp here]
Output (file.il):
[paste the contents of file.il here]
How to Run
python main.py
Output files file.il and file.obj are generated in the project folder.
Requirements
Python 3.x
Author
Madhawi — Qassim University, Computer Science