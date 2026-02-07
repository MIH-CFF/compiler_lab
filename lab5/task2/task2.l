%{
#include <stdio.h>
#include <string.h>
#include "task2.tab.h"
%}

DIGITS  [0-9]+
DOUBLE  {DIGITS}(\.{DIGITS})?
NAME    [a-zA-Z][a-zA-Z0-9]*

%%
[ \t]+          { }     

"sqrt"          { return SQRT; }
"log"           { return LOG; }
"exp"           { return EXP; }
"sin"           { return SIN; }
"cos"           { return COS; }
"tan"           { return TAN; }
"abs"           { return ABS; }
"pow"           { return POW; }

{DOUBLE}        {
                    strcpy(yylval.cvar, yytext);
                    return DOUBLE;
                }

{NAME}          {
                    strcpy(yylval.cvar, yytext);
                    return NAME;
                }

[-+*/%^(),=]     { return yytext[0]; }

\n              { return '\n'; }

.               {
                    printf("Invalid character: %s\n", yytext);
                }
%%

int yywrap() {
    return 1;
}