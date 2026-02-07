%{
#include <stdlib.h>
#include <stdio.h>
#include <string.h>
#include <math.h>

extern FILE* yyin;
int yylex(void);

int t_count = 1;
char *str;

void yyerror(char *s)
{
    fprintf(stderr, "Syntax error: %s\n", s);
}

char* getTemp(int i)
{
    char *ret = (char *)malloc(20);
    sprintf(ret, "t%d", i);
    return ret;
}
%}

%union {
    char cvar[20];
}

%token <cvar> DOUBLE
%token <cvar> NAME
%token SQRT LOG EXP SIN COS TAN ABS POW
%token '\n'

%type <cvar> expr

/* Operator precedence (C-like) */
%left '+' '-'
%left '*' '/' '%'
%right '^'
%right UMINUS

%%
program:
      program line
    | line
    ;

line:
      expr '\n' {
          printf("\n");
      }
    | NAME '=' expr '\n' {
          printf("%s = %s\n", $1, $3);
      }
    ;

expr:
      expr '+' expr {
          strcpy($$, getTemp(t_count));
          printf("%s = %s + %s\n", $$, $1, $3);
          t_count++;
      }
    | expr '-' expr {
          strcpy($$, getTemp(t_count));
          printf("%s = %s - %s\n", $$, $1, $3);
          t_count++;
      }
    | expr '*' expr {
          strcpy($$, getTemp(t_count));
          printf("%s = %s * %s\n", $$, $1, $3);
          t_count++;
      }
    | expr '/' expr {
          strcpy($$, getTemp(t_count));
          printf("%s = %s / %s\n", $$, $1, $3);
          t_count++;
      }
    | expr '%' expr {
          strcpy($$, getTemp(t_count));
          printf("%s = %s %% %s\n", $$, $1, $3);
          t_count++;
      }
    | expr '^' expr {
          strcpy($$, getTemp(t_count));
          printf("%s = pow(%s, %s)\n", $$, $1, $3);
          t_count++;
      }
    | '-' expr %prec UMINUS {
          strcpy($$, getTemp(t_count));
          printf("%s = -%s\n", $$, $2);
          t_count++;
      }
    | SQRT '(' expr ')' {
          strcpy($$, getTemp(t_count));
          printf("%s = sqrt(%s)\n", $$, $3);
          t_count++;
      }
    | LOG '(' expr ')' {
          strcpy($$, getTemp(t_count));
          printf("%s = log(%s)\n", $$, $3);
          t_count++;
      }
    | EXP '(' expr ')' {
          strcpy($$, getTemp(t_count));
          printf("%s = exp(%s)\n", $$, $3);
          t_count++;
      }
    | SIN '(' expr ')' {
          strcpy($$, getTemp(t_count));
          printf("%s = sin(%s)\n", $$, $3);
          t_count++;
      }
    | COS '(' expr ')' {
          strcpy($$, getTemp(t_count));
          printf("%s = cos(%s)\n", $$, $3);
          t_count++;
      }
    | TAN '(' expr ')' {
          strcpy($$, getTemp(t_count));
          printf("%s = tan(%s)\n", $$, $3);
          t_count++;
      }
    | ABS '(' expr ')' {
          strcpy($$, getTemp(t_count));
          printf("%s = abs(%s)\n", $$, $3);
          t_count++;
      }
    | POW '(' expr ',' expr ')' {
          strcpy($$, getTemp(t_count));
          printf("%s = pow(%s, %s)\n", $$, $3, $5);
          t_count++;
      }
    | '(' expr ')' {
          strcpy($$, $2);
      }
    | NAME {
          strcpy($$, $1);
      }
    | DOUBLE {
          strcpy($$, $1);
      }
    ;
%%

int main()
{
    yyin = fopen("input.txt", "r");
    yyparse();
    return 0;
}