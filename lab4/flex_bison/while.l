%{
#include <stdio.h>
#include <stdlib.h>
#include "while.tab.h"
%}

%%

"while"             { return WHILE; }

"("                 { return LPAREN; }
")"                 { return RPAREN; }
"{"                 { return LBRACE; }
"}"                 { return RBRACE; }

";"                 { return SEMICOLON; }
"="                 { return ASSIGN; }

"=="                { return EQ; }
"!="                { return NE; }
"<="                { return LE; }
">="                { return GE; }
"<"                 { return LT; }
">"                 { return GT; }

"+"                 { return PLUS; }
"-"                 { return MINUS; }
"*"                 { return MUL; }
"/"                 { return DIV; }

[0-9]+              { yylval.num = atoi(yytext); return NUMBER; }
[a-zA-Z_][a-zA-Z0-9_]* { return ID; }

[ \t\r\n]+          ;   // ignore whitespace

.                   { printf("Unknown character: %s\n", yytext); }

%%

int yywrap() {
    return 1;
}
