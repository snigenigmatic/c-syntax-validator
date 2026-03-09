%{
#include <stdio.h>
#include <stdlib.h>

extern int yylex();
extern int yylineno;
extern char* yytext;
extern FILE* yyin;

void yyerror(const char *s) {
    fprintf(stderr, "Syntax error at line %d, token %s: %s\n", yylineno, yytext, s);
}
%}

%token INT FLOAT CHAR DOUBLE
%token IF ELSE DO WHILE FOR RETURN
%token SWITCH CASE DEFAULT BREAK
%token ID NUM STRING_LITERAL
%token LE GE EQ NE AND OR INC DEC

%nonassoc IFX
%nonassoc ELSE

%right '='
%left OR
%left AND
%left EQ NE
%left '<' '>' LE GE
%left '+' '-'
%left '*' '/' '%'
%right '!' '&'
%left INC DEC
%left '[' '('

%%

program:
     ext_declarations
   ;

ext_declarations:
     ext_declarations ext_declaration
   | /* empty */
   ;

ext_declaration:
     declaration
   | function_def
   ;

function_def:
     type ID '(' param_list ')' block
   | type ID '(' ')' block
   ;

param_list:
     param
   | param_list ',' param
   ;

param:
     type ID
   ;

block:
     '{' statements '}'
   ;

statements:
     statements statement
   | /* empty */
   ;

statement:
     declaration
   | if_stmt
   | while_stmt
   | for_stmt
   | switch_stmt
   | do_while_stmt
   | block
   | expr_stmt
   | RETURN expr ';'
   | RETURN ';'
   | BREAK ';'
   ;

declaration:
     type decl_list ';'
   ;

type:
     INT | FLOAT | CHAR | DOUBLE
   ;

decl_list:
     declarator
   | decl_list ',' declarator
   ;

declarator:
     ID
   | ID '=' expr
   | ID array_suffix
   ;

array_suffix:
     '[' expr ']'
   | array_suffix '[' expr ']'
   ;

if_stmt:
     IF '(' expr ')' statement %prec IFX
   | IF '(' expr ')' statement ELSE statement
   ;

while_stmt:
     WHILE '(' expr ')' statement
   ;

for_stmt:
     FOR '(' opt_for_init ';' opt_expr ';' opt_for_update ')' statement
   ;

opt_for_init:
     /* empty */
   | for_decl
   | expr_seq
   ;

for_decl:
     type decl_list
   ;

opt_for_update:
     /* empty */
   | expr_seq
   ;

opt_expr:
     /* empty */
   | expr
   ;

expr_seq:
     expr
   | expr_seq ',' expr
   ;

switch_stmt:
     SWITCH '(' expr ')' '{' switch_body '}'
   ;

switch_body:
     /* empty */
   | switch_body switch_item
   ;

switch_item:
     CASE expr ':' statements
   | DEFAULT ':' statements
   ;

do_while_stmt:
     DO statement WHILE '(' expr ')' ';'
   ;

expr_stmt:
     expr ';'
   | ';'
   ;

expr:
     expr '=' expr
   | expr OR expr
   | expr AND expr
   | expr EQ expr
   | expr NE expr
   | expr '<' expr
   | expr '>' expr
   | expr LE expr
   | expr GE expr
   | expr '+' expr
   | expr '-' expr
   | expr '*' expr
   | expr '/' expr
   | expr '%' expr
   | '!' expr
   | '&' expr
   | expr INC
   | expr DEC
   | INC expr
   | DEC expr
   | '(' expr ')'
   | expr '[' expr ']'
   | ID '(' arg_list ')'
   | ID '(' ')'
   | ID
   | NUM
   | STRING_LITERAL
   ;

arg_list:
     expr
   | arg_list ',' expr
   ;

%%

int main(int argc, char **argv) {
    if (argc > 1) {
        FILE *fp = fopen(argv[1], "r");
        if (!fp) {
            perror("Error opening file");
            return 1;
        }
        yyin = fp;
    }
    if (yyparse() == 0) {
        printf("Syntax valid.\n");
    }
    return 0;
}
