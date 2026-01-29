%{
#include <stdio.h>
%}

%%
"=="        { printf("%s : Relational Operator\n", yytext); }
"!="        { printf("%s : Relational Operator\n", yytext); }
">="        { printf("%s : Relational Operator\n", yytext); }
"<="        { printf("%s : Relational Operator\n", yytext); }
">"         { printf("%s : Relational Operator\n", yytext); }
"<"         { printf("%s : Relational Operator\n", yytext); }
"&&"        { printf("%s : Logical Operator\n", yytext); }
"||"        { printf("%s : Logical Operator\n", yytext); }
"!"         { printf("%s : Logical Operator\n", yytext); }
"="         { printf("%s : Assignment Operator\n", yytext); }
"+"         { printf("%s : Arithmetic Operator\n", yytext); }
"-"         { printf("%s : Arithmetic Operator\n", yytext); }
"*"         { printf("%s : Arithmetic Operator\n", yytext); }
"/"         { printf("%s : Arithmetic Operator\n", yytext); }
"%"         { printf("%s : Arithmetic Operator\n", yytext); }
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
