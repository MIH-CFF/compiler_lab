%{
#include <stdio.h>
#include <string.h>
#include "task1.tab.h"
%}

DIGITS  [0-9]+
NAME    [a-zA-Z][a-zA-Z0-9]*

%%
[ \t]+          { }         

"=="            { return EQ; }
"!="            { return NE; }
"&&"            { return AND; }
"||"            { return OR; }
"!"             { return NOT; }

"+="            { return PEQ; }
"-="            { return MEQ; }
"*="            { return TEQ; }
"/="            { return DEQ; }
"%="            { return MODEQ; }
"**="           { return EXPEQ; }
"//="           { return IDIVEQ; }

"**"            { return EXP; }
"//"            { return IDIV; }

{DIGITS}        {
                    strcpy(yylval.cvar, yytext);
                    return NUM;
                }

{NAME}          {
                    strcpy(yylval.cvar, yytext);
                    return NAME;
                }

[-+*/%^&|<>=()] { return yytext[0]; }

\n              { return '\n'; }

.               {
                    printf("Invalid character: %s\n", yytext);
                }
%%

int yywrap() {
    return 1;
}