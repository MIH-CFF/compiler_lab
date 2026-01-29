%{
#include <stdio.h>
%}

%%
[+-]?[0-9]*\.[0-9]+([eE][+-]?[0-9]+)? { printf("%s : Float\n", yytext); }
[+-]?[0-9]+            { printf("%s : Integer\n", yytext); }
[ \t\n]+                            ;   
.                                   ;  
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
