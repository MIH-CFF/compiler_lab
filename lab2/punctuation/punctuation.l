%{
#include <stdio.h>
%}

%%
"{"     { printf("{ : Special Symbol\n"); }
"}"     { printf("} : Special Symbol\n"); }
"("     { printf("( : Special Symbol\n"); }
")"     { printf(") : Special Symbol\n"); }
";"     { printf("; : Special Symbol\n"); }
","     { printf(", : Special Symbol\n"); }
"["     { printf("[ : Special Symbol\n"); }
"]"     { printf("] : Special Symbol\n"); }
"."     { printf(". : Special Symbol\n"); }

[ \t\n]+    ; 
.           ;  
%%

int main()
{
    FILE *f = fopen("input.txt", "r");
    if (!f)
    {
        printf("Error: Cannot open input.txt\n");
        return 1;
    }

    yyin = f;
    yylex();
    fclose(f);
    return 0;
}

int yywrap()
{
    return 1;
}
