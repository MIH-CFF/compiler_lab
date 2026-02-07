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

%token <cvar> NUM
%token <cvar> NAME
%token EQ NE AND OR NOT
%token PEQ MEQ TEQ DEQ MODEQ EXPEQ IDIVEQ
%token EXP IDIV
%token '\n'

%type <cvar> expr term factor unary primary

/* Operator precedence */
%right '='
%left OR
%left AND
%left EQ NE
%left '<' '>'
%left '+' '-'
%left '*' '/' '%' IDIV
%right EXP
%right NOT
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
    | NAME PEQ expr '\n' {
          str = getTemp(t_count);
          printf("%s = %s + %s\n", str, $1, $3);
          printf("%s = %s\n", $1, str);
          t_count++;
      }
    | NAME MEQ expr '\n' {
          str = getTemp(t_count);
          printf("%s = %s - %s\n", str, $1, $3);
          printf("%s = %s\n", $1, str);
          t_count++;
      }
    | NAME TEQ expr '\n' {
          str = getTemp(t_count);
          printf("%s = %s * %s\n", str, $1, $3);
          printf("%s = %s\n", $1, str);
          t_count++;
      }
    | NAME DEQ expr '\n' {
          str = getTemp(t_count);
          printf("%s = %s / %s\n", str, $1, $3);
          printf("%s = %s\n", $1, str);
          t_count++;
      }
    | NAME MODEQ expr '\n' {
          str = getTemp(t_count);
          printf("%s = %s %% %s\n", str, $1, $3);
          printf("%s = %s\n", $1, str);
          t_count++;
      }
    | NAME EXPEQ expr '\n' {
          str = getTemp(t_count);
          printf("%s = %s ** %s\n", str, $1, $3);
          printf("%s = %s\n", $1, str);
          t_count++;
      }
    | NAME IDIVEQ expr '\n' {
          str = getTemp(t_count);
          printf("%s = %s // %s\n", str, $1, $3);
          printf("%s = %s\n", $1, str); 
          t_count++;
      }
    ;

expr:
      expr OR expr {
          strcpy($$, getTemp(t_count));
          printf("%s = %s || %s\n", $$, $1, $3);
          t_count++;
      }
    | expr AND expr {
          strcpy($$, getTemp(t_count));
          printf("%s = %s && %s\n", $$, $1, $3);
          t_count++;
      }
    | expr EQ expr {
          strcpy($$, getTemp(t_count));
          printf("%s = %s == %s\n", $$, $1, $3);
          t_count++;
      }
    | expr NE expr {
          strcpy($$, getTemp(t_count));
          printf("%s = %s != %s\n", $$, $1, $3);
          t_count++;
      }
    | expr '<' expr {
          strcpy($$, getTemp(t_count));
          printf("%s = %s < %s\n", $$, $1, $3);
          t_count++;
      }
    | expr '>' expr {
          strcpy($$, getTemp(t_count));
          printf("%s = %s > %s\n", $$, $1, $3);
          t_count++;
      }
    | expr '+' expr {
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
    | expr EXP expr {
          strcpy($$, getTemp(t_count));
          printf("%s = %s ** %s\n", $$, $1, $3);
          t_count++;
      }
    | expr IDIV expr {
          strcpy($$, getTemp(t_count));
          printf("%s = %s // %s\n", $$, $1, $3);
          t_count++;
      }
    | NOT expr %prec NOT {
          strcpy($$, getTemp(t_count));
          printf("%s = !%s\n", $$, $2);
          t_count++;
      }
    | '(' expr ')' {
          strcpy($$, $2);
      }
    | term {
          strcpy($$, $1);
      }
    | '-' expr %prec UMINUS {
          strcpy($$, getTemp(t_count));
          printf("%s = -%s\n", $$, $2);
          t_count++;
      }
    ;

term:
      factor {
          strcpy($$, $1);
      }
    ;

factor:
      unary {
          strcpy($$, $1);
      }
    ;

unary:
      primary {
          strcpy($$, $1);
      }
    ;

primary:
      NAME   { strcpy($$, $1); }
    | NUM    { strcpy($$, $1); }
    ;

%%

int main()
{
    yyin = fopen("input.txt", "r");
    yyparse();
    return 0;
}