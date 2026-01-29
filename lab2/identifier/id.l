%{
#include <stdio.h>
%}

%%
[a-zA-Z_][a-zA-Z0-9_]* {
    printf("%s : Valid Identifier\n", yytext);
}

[0-9]+[a-zA-Z_][a-zA-Z0-9_]* {
    printf("%s : Invalid Identifier\n", yytext);
}

[^ \t\n]+ {
    printf("%s : Invalid Identifier\n", yytext);
}

[ \t\n]+    ;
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
