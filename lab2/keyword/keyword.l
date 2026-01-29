%{
#include <stdio.h>
%}

%%
auto|break|case|char|const|continue|default|do|double|else|enum|extern|float|for|goto|if|int|long|register|return|short|signed|sizeof|static|struct|switch|typedef|union|unsigned|void|volatile|while {printf("%s : Keyword\n", yytext);}
[a-zA-Z_][a-zA-Z0-9_]*    ;   
[ \t\n]+                  ;  
.                         ;   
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
