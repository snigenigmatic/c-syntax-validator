%{
#include <stdio.h>
#include <string.h>
#include "y.tab.h"
%}

%option noyywrap
%option yylineno

DIGIT           [0-9]
LETTER          [a-zA-Z_]
IDENTIFIER      {LETTER}({LETTER}|{DIGIT})*
INT_CONST       {DIGIT}+
FLOAT_CONST     {DIGIT}+\.{DIGIT}+([eE][+-]?{DIGIT}+)?
CHAR_CONST      \'([^\\\n]|(\\.))*\'
STRING_LITERAL  \"([^\\\n]|(\\.))*\"

%%

"int"     { return INT; }
"float"   { return FLOAT; }
"char"    { return CHAR; }
"double"  { return DOUBLE; }
"if"      { return IF; }
"else"    { return ELSE; }
"do"      { return DO; }
"while"   { return WHILE; }
"for"     { return FOR; }
"switch"  { return SWITCH; }
"case"    { return CASE; }
"default" { return DEFAULT; }
"break"   { return BREAK; }
"return"  { return RETURN; }
"auto"|"const"|"continue"|"enum"|"extern"|"goto"|"inline"|"long"|"register"|"restrict"|"short"|"signed"|"sizeof"|"static"|"struct"|"typedef"|"union"|"unsigned"|"void"|"volatile" { }

{FLOAT_CONST}    { return NUM; }
{INT_CONST}      { return NUM; }
{CHAR_CONST}     { return NUM; }
{STRING_LITERAL} { return STRING_LITERAL; }

"=="  { return EQ; }
"!="  { return NE; }
"<="  { return LE; }
">="  { return GE; }
"++"  { return INC; }
"--"  { return DEC; }
"&&"  { return AND; }
"||"  { return OR; }
"+="|"-="|"*="|"/="|"%="|"<<"|">>" { }

"+"  { return '+'; }
"-"  { return '-'; }
"*"  { return '*'; }
"/"  { return '/'; }
"%"  { return '%'; }
"="  { return '='; }
"<"  { return '<'; }
">"  { return '>'; }
"!"  { return '!'; }
"&"  { return '&'; }
"|"  { }
"^"  { }
"~"  { }
"?"  { }

";"  { return ';'; }
","  { return ','; }
"("  { return '('; }
")"  { return ')'; }
"{"  { return '{'; }
"}"  { return '}'; }
"["  { return '['; }
"]"  { return ']'; }
":"  { return ':'; }
"."  { return '.'; }

{IDENTIFIER} { return ID; }

"//".* { }
^[ \t]*"#".* { }
"/*"([^*]|[\r\n]|(\*+([^*/]|[\r\n])))*"*"+"/" { }
[ \t\r\n]+ { }

. { printf("UNKNOWN : %s\n", yytext); }

%%
