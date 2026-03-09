# Compiler Design - C Syntax Validator (UE23CS341B)

This project implements a C syntax validator using Lex and Yacc. It checks for syntax errors in C code and provides feedback on any issues found.

## Files
- `c_lexer.l`: Lex file that defines the lexical analyzer for C syntax.
- `parser.y`: Yacc file that defines the grammar and syntax rules for C.
- `.gitignore`: Specifies files to be ignored by Git.
- `sample.c`: A sample C source file to test the validator.

## Usage
1. Install Lex and Yacc if you haven't already.
2. Compile the Lex and Yacc files:
    ```bash
    yacc -d parser.y
    lex c_lexer.l
    gcc lex.yy.c parser.tab.c -o validator -lfl
    ```
3. Run the validator on a C source file:
    ```bash
    ./validator sample.c
    ```
## Notes
- The validator checks for syntax errors but does not perform semantic analysis.
