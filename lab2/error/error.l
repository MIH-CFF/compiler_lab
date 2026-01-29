%{
#include <stdio.h>
#include <string.h>
%}

/* Definitions */
LETTER      [a-zA-Z_]
DIGIT       [0-9]
ID          {LETTER}({LETTER}|{DIGIT})*
INVALID_ID1 {DIGIT}+({LETTER}|{DIGIT})+
INVALID_CHAR [@#$]

%%
"/*"[^{*/}]*$ {
    printf("Error : Unclosed comment\n");
}

\"([^\"\n])* {
    printf("Error : Unterminated string\n");
    printf("literal %s\n", yytext);
    }
{DIGIT}+{LETTER}+ {printf("Error : Invalid identifier '%s'\n", yytext);}
{ID}{INVALID_CHAR}+ {printf("Error : Invalid character '%c' in identifier %s\n", yytext[strlen(yytext)-1], yytext);}
{ID} ;
[ \t\n]+   ; 
[@$#] {printf("Error : Invalid character '%s'\n", yytext);}
. ;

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
