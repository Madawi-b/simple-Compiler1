Simple Compiler
A compiler written in Python that translates a simple C/Python-style language into a stack-based intermediate language (IL) and then into machine code.
مترجم (Compiler) مكتوب بلغة Python يحوّل لغة بسيطة إلى كود وسيط (IL) ثم إلى كود آلة.
Features
Lexical analysis (Lexer)
Syntax analysis (recursive-descent Parser)
Symbol table
Error reporting
Support for assignments, arithmetic expressions with parentheses, and for loops
Intermediate code generation (file.il) and machine code output (file.obj)
Project Structure
File Purpose
main.py Entry point: opens the output files and runs the front end
lexer.py Splits the source code into tokens
parser.py Checks the grammar and drives code generation
symbol.py Symbol table (variables and declarations)
emitter.py Writes the IL and machine code to the output files
error.py Reports compilation errors
How It Works
Source (file.exp) → Lexer → Parser → Emitter → file.il (IL) + file.obj (machine code)
Code generation happens during parsing (syntax-directed translation). Expressions are compiled to stack operations (push / pop) that use the temporary registers r1 and r2.
Example
Input (file.exp):
void main()
begin
y = 2;
for x in range(10):
y = y * (y + 1);
end
Output (file.il):
main:
push 2
pop y
movx , 14
for:
cmpx 0
be endforpush y
push y
push 1
pop r1
pop r2
add r2, r1
push r2
pop r1
pop r2
mul r2, r1
push r2
pop y
sub y 1
be for
endfor:
How to Run
Write your source code in file.exp.
Run:
python main.py
The output files file.il and file.obj are generated in the project folder. Compilation errors, if any, are written to file.err.
Requirements
Python 3.x
Author
Madhawi — Qassim University, Computer Science
