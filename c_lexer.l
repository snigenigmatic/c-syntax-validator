%{
#include <stdio.h>
#include <string.h>
#include "y.tab.h"
%}

%option noyywrap

DIGIT           [0-9]
LETTER          [a-zA-Z_]
IDENTIFIER      {LETTER}({LETTER}|{DIGIT})*
INT_CONST       {DIGIT}+
FLOAT_CONST     {DIGIT}+\.{DIGIT}+([eE][+-]?{DIGIT}+)?
CHAR_CONST      \'([^\\\n]|(\\.))\'
STRING_LITERAL  \"([^\\\n]|(\\.))*\"

%%

"int"     { printf("KEYWORD : %s\n", yytext); return INT; }
"float"   { printf("KEYWORD : %s\n", yytext); return FLOAT; }
"char"    { printf("KEYWORD : %s\n", yytext); return CHAR; }
"double"  { printf("KEYWORD : %s\n", yytext); return DOUBLE; }
"if"      { printf("KEYWORD : %s\n", yytext); return IF; }
"else"    { printf("KEYWORD : %s\n", yytext); return ELSE; }
"do"      { printf("KEYWORD : %s\n", yytext); return DO; }
"while"   { printf("KEYWORD : %s\n", yytext); return WHILE; }
"for"     { printf("KEYWORD : %s\n", yytext); return FOR; }
"switch"  { printf("KEYWORD : %s\n", yytext); return SWITCH; }
"case"    { printf("KEYWORD : %s\n", yytext); return CASE; }
"default" { printf("KEYWORD : %s\n", yytext); return DEFAULT; }
"break"   { printf("KEYWORD : %s\n", yytext); return BREAK; }
"return"  { printf("KEYWORD : %s\n", yytext); return RETURN; }
"auto"|"const"|"continue"|"enum"|"extern"|"goto"|"inline"|"long"|"register"|"restrict"|"short"|"signed"|"sizeof"|"static"|"struct"|"typedef"|"union"|"unsigned"|"void"|"volatile" {
    printf("KEYWORD : %s\n", yytext);
}

{FLOAT_CONST}    { printf("FLOAT_CONST : %s\n", yytext);    return NUM; }
{INT_CONST}      { printf("INT_CONST : %s\n", yytext);      return NUM; }
{CHAR_CONST}     { printf("CHAR_CONST : %s\n", yytext);     return NUM; }
{STRING_LITERAL} { printf("STRING_LITERAL : %s\n", yytext); return STRING_LITERAL; }

"=="  { printf("OPERATOR : %s\n", yytext); return EQ; }
"!="  { printf("OPERATOR : %s\n", yytext); return NE; }
"<="  { printf("OPERATOR : %s\n", yytext); return LE; }
">="  { printf("OPERATOR : %s\n", yytext); return GE; }
"++"  { printf("OPERATOR : %s\n", yytext); return INC; }
"--"  { printf("OPERATOR : %s\n", yytext); return DEC; }
"&&"  { printf("OPERATOR : %s\n", yytext); return AND; }
"||"  { printf("OPERATOR : %s\n", yytext); return OR; }
"+="|"-="|"*="|"/="|"%="|"<<"|">>" { printf("OPERATOR : %s\n", yytext); }

"+"  { printf("OPERATOR : %s\n", yytext); return '+'; }
"-"  { printf("OPERATOR : %s\n", yytext); return '-'; }
"*"  { printf("OPERATOR : %s\n", yytext); return '*'; }
"/"  { printf("OPERATOR : %s\n", yytext); return '/'; }
"%"  { printf("OPERATOR : %s\n", yytext); return '%'; }
"="  { printf("OPERATOR : %s\n", yytext); return '='; }
"<"  { printf("OPERATOR : %s\n", yytext); return '<'; }
">"  { printf("OPERATOR : %s\n", yytext); return '>'; }
"!"  { printf("OPERATOR : %s\n", yytext); return '!'; }
"&"  { printf("OPERATOR : %s\n", yytext); return '&'; }
"|"  { printf("OPERATOR : %s\n", yytext); }
"^"  { printf("OPERATOR : %s\n", yytext); }
"~"  { printf("OPERATOR : %s\n", yytext); }
"?"  { printf("OPERATOR : %s\n", yytext); }

";"  { printf("PUNCTUATOR : %s\n", yytext); return ';'; }
","  { printf("PUNCTUATOR : %s\n", yytext); return ','; }
"("  { printf("PUNCTUATOR : %s\n", yytext); return '('; }
")"  { printf("PUNCTUATOR : %s\n", yytext); return ')'; }
"{"  { printf("PUNCTUATOR : %s\n", yytext); return '{'; }
"}"  { printf("PUNCTUATOR : %s\n", yytext); return '}'; }
"["  { printf("PUNCTUATOR : %s\n", yytext); return '['; }
"]"  { printf("PUNCTUATOR : %s\n", yytext); return ']'; }
":"  { printf("PUNCTUATOR : %s\n", yytext); return ':'; }
"."  { printf("PUNCTUATOR : %s\n", yytext); return '.'; }

{IDENTIFIER} { printf("IDENTIFIER : %s\n", yytext); return ID; }

"//".* { }

^[ \t]*"#".* { }

"/*"([^*]|[\r\n]|(\*+([^*/]|[\r\n])))*"*"+"/" { }

[ \t\r\n]+ { }

. { printf("UNKNOWN : %s\n", yytext); }

%%
