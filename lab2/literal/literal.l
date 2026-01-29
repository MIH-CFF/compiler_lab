%{
#include <stdio.h>
%}

%%
\'\'|\"\"   { printf("%s : Empty literal (Invalid)\n"); }
\'[^\'\n]*\n { printf("%s : Unterminated literal (Invalid)\n"); }
\'[^\'\n][^\'\n]+\' { printf("%s : Multiple character (Invalid)\n"); }
\'[^\'\n]\'  { printf("%s : Valid Character constant\n"); }
\"[^\"\n]*\n { printf("%s : Unterminated string Literal\n"); }
\"[^\"\n]*\"    { printf("%s : Valid string Literal\n"); }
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
