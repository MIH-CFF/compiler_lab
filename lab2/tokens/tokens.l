%{
#include <stdio.h>

/* Token counters */
int keyword_count = 0;
int identifier_count = 0;
int operator_count = 0;
int constant_count = 0;
int special_count = 0;
int string_count = 0;
int comment_count = 0;
int invalid_count = 0;
%}

/* Definitions */
KEYWORD     auto|break|case|char|const|continue|default|do|double|else|enum|extern|float|for|goto|if|int|long|register|return|short|signed|sizeof|static|struct|switch|typedef|union|unsigned|void|volatile|while
ID          [a-zA-Z_][a-zA-Z0-9_]*
INTCONST    [+-]?[0-9]+
FLOATCONST  [+-]?[0-9]*\.[0-9]+([eE][+-]?[0-9]+)?
OPERATOR    "=="|"!="|">="|"<="|"&&"|"||"|"+"|"-"|"*"|"/"|"%"|"="|">"|"<"|"!"
SPECIAL     [\{\}\(\)\[\];,\.]

%%
"//".*"\n" {
    printf("< %s, Comment >\n", yytext);
    comment_count++;
}

"/*"[^{*/}]*"*/" {
    printf("< %s, Comment  >\n", yytext);
    comment_count++;
}

\".*\" {
    printf("< %s, String_literal >\n", yytext);
    string_count++;
}
{KEYWORD} {
    printf("< %s, Keyword >\n", yytext);
    keyword_count++;
}

{ID} {
    printf("< %s, Identifier >\n", yytext);
    identifier_count++;
}
{FLOATCONST} {
    printf("< %s, Constant >\n", yytext);
    constant_count++;
}

{INTCONST} {
    printf("< %s, Constant >\n", yytext);
    constant_count++;
}
{OPERATOR} {
    printf("< %s, Operator >\n", yytext);
    operator_count++;
}
{SPECIAL} {
    printf("< %s, Special_symbol >\n", yytext);
    special_count++;
}
[^ \t\n]+ {
    invalid_count++;
}
[ \t\n]+   ;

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

    printf("\n===== TOKEN COUNTS =====\n");
    printf("Keywords        : %d\n", keyword_count);
    printf("Identifiers     : %d\n", identifier_count);
    printf("Constants       : %d\n", constant_count);
    printf("Operators       : %d\n", operator_count);
    printf("Special Symbols : %d\n", special_count);
    printf("String Literals : %d\n", string_count);
    printf("Comments        : %d\n", comment_count);
    printf("Invalid Tokens  : %d\n", invalid_count);

    fclose(f);
    return 0;
}

int yywrap()
{
    return 1;
}
