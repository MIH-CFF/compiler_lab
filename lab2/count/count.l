%{
#include <stdio.h>

int char_count = 0;
int word_count = 0;
int line_count = 1;
%}

%%
\n              { line_count++; char_count++; }
[ \t]+          { char_count += yyleng; }
[0-9A-Za-z]+    { word_count++; char_count += yyleng; }
.               { char_count++; }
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

    printf("Total Characters : %d\n", char_count);
    printf("Total Words      : %d\n", word_count);
    printf("Total Lines      : %d\n", line_count);

    fclose(f);
    return 0;
}

int yywrap()
{
    return 1;
}
