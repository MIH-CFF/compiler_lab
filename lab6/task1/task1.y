%{
#include <stdlib.h>
#include <stdio.h>
#include <string.h>
#include <math.h>

extern FILE* yyin;
int yylex(void);
FILE *tac;
int t_count = 0;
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
FILE *ac;
char regs[20][4];
int reg_count = 0;

char* assignReg() {
    sprintf(regs[reg_count], "R%d", reg_count);
    return regs[reg_count++];
}

char* regStack[20];
int top = -1;

void push(char* x) {
    top++;
    regStack[top] = strdup(x); 
}

char* pop() {
    char* topReg = regStack[top];
    top--;
    return topReg;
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
          fprintf( tac, "\n");
          fprintf(ac, "\n");
          reg_count = 0;
          top = -1;
      }
    | NAME '=' expr '\n' {
          fprintf( tac, "%s = %s\n", $1, $3);
          char* result = pop();
          if(result[0] == '#') {
              char* r = assignReg();
              fprintf(ac, "MOV %s, %s\n", r, result);
              fprintf(ac, "MOV %s, %s\n", $1, r);
          } else {
              fprintf(ac, "MOV %s, %s\n", $1, result);
          }
          reg_count = 0;
          top = -1;
      }
    | NAME PEQ expr '\n' {
          str = getTemp(t_count);
          fprintf( tac, "%s = %s + %s\n", str, $1, $3);
          fprintf( tac, "%s = %s\n", $1, str);
          
          char* expr_reg = pop();
          char* var_reg = assignReg();
          fprintf(ac, "MOV %s, %s\n", var_reg, $1);
          fprintf(ac, "ADD %s, %s\n", var_reg, expr_reg);
          fprintf(ac, "MOV %s, %s\n", $1, var_reg);
          
          t_count++;
          reg_count = 0;
          top = -1;
      }
    | NAME MEQ expr '\n' {
          str = getTemp(t_count);
          fprintf( tac, "%s = %s - %s\n", str, $1, $3);
          fprintf( tac, "%s = %s\n", $1, str);
          
          char* expr_reg = pop();
          char* var_reg = assignReg();
          fprintf(ac, "MOV %s, %s\n", var_reg, $1);
          fprintf(ac, "SUB %s, %s\n", var_reg, expr_reg);
          fprintf(ac, "MOV %s, %s\n", $1, var_reg);
          
          t_count++;
          reg_count = 0;
          top = -1;
      }
    | NAME TEQ expr '\n' {
          str = getTemp(t_count);
          fprintf( tac, "%s = %s * %s\n", str, $1, $3);
          fprintf( tac, "%s = %s\n", $1, str);
          
          char* expr_reg = pop();
          char* var_reg = assignReg();
          fprintf(ac, "MOV %s, %s\n", var_reg, $1);
          fprintf(ac, "MUL %s, %s\n", var_reg, expr_reg);
          fprintf(ac, "MOV %s, %s\n", $1, var_reg);
          
          t_count++;
          reg_count = 0;
          top = -1;
      }
    | NAME DEQ expr '\n' {
          str = getTemp(t_count);
          fprintf( tac, "%s = %s / %s\n", str, $1, $3);
          fprintf( tac, "%s = %s\n", $1, str);
          
          char* expr_reg = pop();
          char* var_reg = assignReg();
          fprintf(ac, "MOV %s, %s\n", var_reg, $1);
          fprintf(ac, "DIV %s, %s\n", var_reg, expr_reg);
          fprintf(ac, "MOV %s, %s\n", $1, var_reg);
          
          t_count++;
          reg_count = 0;
          top = -1;
      }
    | NAME MODEQ expr '\n' {
          str = getTemp(t_count);
          fprintf( tac, "%s = %s %% %s\n", str, $1, $3);
          fprintf( tac, "%s = %s\n", $1, str);
          
          char* expr_reg = pop();
          char* var_reg = assignReg();
          fprintf(ac, "MOV %s, %s\n", var_reg, $1);
          fprintf(ac, "MOD %s, %s\n", var_reg, expr_reg);
          fprintf(ac, "MOV %s, %s\n", $1, var_reg);
          
          t_count++;
          reg_count = 0;
          top = -1;
      }
    | NAME EXPEQ expr '\n' {
          str = getTemp(t_count);
          fprintf( tac, "%s = %s ** %s\n", str, $1, $3);
          fprintf( tac, "%s = %s\n", $1, str);
          
          char* expr_reg = pop();
          char* var_reg = assignReg();
          fprintf(ac, "MOV %s, %s\n", var_reg, $1);
          fprintf(ac, "POW %s, %s\n", var_reg, expr_reg);
          fprintf(ac, "MOV %s, %s\n", $1, var_reg);
          
          t_count++;
          reg_count = 0;
          top = -1;
      }
    | NAME IDIVEQ expr '\n' {
          str = getTemp(t_count);
          fprintf( tac, "%s = %s // %s\n", str, $1, $3);
          fprintf( tac, "%s = %s\n", $1, str);
          
          char* expr_reg = pop();
          char* var_reg = assignReg();
          fprintf(ac, "MOV %s, %s\n", var_reg, $1);
          fprintf(ac, "IDIV %s, %s\n", var_reg, expr_reg);
          fprintf(ac, "MOV %s, %s\n", $1, var_reg);
          
          t_count++;
          reg_count = 0;
          top = -1;
      }
    ;

expr:
      expr OR expr {
          strcpy($$, getTemp(t_count));
          fprintf( tac, "%s = %s || %s\n", $$, $1, $3);
          
          char* rop = pop();
          char* lop = pop();
          
          if(lop[0] == '#') {
              char* r = assignReg();
              fprintf(ac, "MOV %s, %s\n", r, lop);
              lop = r;
          }
          
          fprintf(ac, "OR %s, %s\n", lop, rop);
          push(lop);
          
          t_count++;
      }
    | expr AND expr {
          strcpy($$, getTemp(t_count));
          fprintf( tac, "%s = %s && %s\n", $$, $1, $3);
          
          char* rop = pop();
          char* lop = pop();
          
          if(lop[0] == '#') {
              char* r = assignReg();
              fprintf(ac, "MOV %s, %s\n", r, lop);
              lop = r;
          }
          
          fprintf(ac, "AND %s, %s\n", lop, rop);
          push(lop);
          
          t_count++;
      }
    | expr EQ expr {
          strcpy($$, getTemp(t_count));
          fprintf( tac, "%s = %s == %s\n", $$, $1, $3);
          
          char* rop = pop();
          char* lop = pop();
          
          if(lop[0] == '#') {
              char* r = assignReg();
              fprintf(ac, "MOV %s, %s\n", r, lop);
              lop = r;
          }
          
          fprintf(ac, "CMPEQ %s, %s\n", lop, rop);
          push(lop);
          
          t_count++;
      }
    | expr NE expr {
          strcpy($$, getTemp(t_count));
          fprintf( tac, "%s = %s != %s\n", $$, $1, $3);
          
          char* rop = pop();
          char* lop = pop();
          
          if(lop[0] == '#') {
              char* r = assignReg();
              fprintf(ac, "MOV %s, %s\n", r, lop);
              lop = r;
          }
          
          fprintf(ac, "CMPNE %s, %s\n", lop, rop);
          push(lop);
          
          t_count++;
      }
    | expr '<' expr {
          strcpy($$, getTemp(t_count));
          fprintf( tac, "%s = %s < %s\n", $$, $1, $3);
          
          char* rop = pop();
          char* lop = pop();
          
          if(lop[0] == '#') {
              char* r = assignReg();
              fprintf(ac, "MOV %s, %s\n", r, lop);
              lop = r;
          }
          
          fprintf(ac, "CMPLT %s, %s\n", lop, rop);
          push(lop);
          
          t_count++;
      }
    | expr '>' expr {
          strcpy($$, getTemp(t_count));
          fprintf( tac, "%s = %s > %s\n", $$, $1, $3);
          
          char* rop = pop();
          char* lop = pop();
          
          if(lop[0] == '#') {
              char* r = assignReg();
              fprintf(ac, "MOV %s, %s\n", r, lop);
              lop = r;
          }
          
          fprintf(ac, "CMPGT %s, %s\n", lop, rop);
          push(lop);
          
          t_count++;
      }
    | expr '+' expr {
          strcpy($$, getTemp(t_count));
          fprintf( tac, "%s = %s + %s\n", $$, $1, $3);
          
          char* rop = pop();
          char* lop = pop();
          if(lop[0] == '#') {
              char* r = assignReg();
              fprintf(ac, "MOV %s, %s\n", r, lop);
              lop = r;
          }
          
          fprintf(ac, "ADD %s, %s\n", lop, rop);
          push(lop);
          
          t_count++;
      }
    | expr '-' expr {
          strcpy($$, getTemp(t_count));
          fprintf( tac, "%s = %s - %s\n", $$, $1, $3);
          
          char* rop = pop();
          char* lop = pop();
          
          if(lop[0] == '#') {
              char* r = assignReg();
              fprintf(ac, "MOV %s, %s\n", r, lop);
              lop = r;
          }
          
          fprintf(ac, "SUB %s, %s\n", lop, rop);
          push(lop);
          
          t_count++;
      }
    | expr '*' expr {
          strcpy($$, getTemp(t_count));
          fprintf( tac, "%s = %s * %s\n", $$, $1, $3);
          
          char* rop = pop();
          char* lop = pop();
          
          if(lop[0] == '#') {
              char* r = assignReg();
              fprintf(ac, "MOV %s, %s\n", r, lop);
              lop = r;
          }
          
          fprintf(ac, "MUL %s, %s\n", lop, rop);
          push(lop);
          
          t_count++;
      }
    | expr '/' expr {
          strcpy($$, getTemp(t_count));
          fprintf( tac, "%s = %s / %s\n", $$, $1, $3);
          
          char* rop = pop();
          char* lop = pop();
          
          if(lop[0] == '#') {
              char* r = assignReg();
              fprintf(ac, "MOV %s, %s\n", r, lop);
              lop = r;
          }
          
          fprintf(ac, "DIV %s, %s\n", lop, rop);
          push(lop);
          
          t_count++;
      }
    | expr '%' expr {
          strcpy($$, getTemp(t_count));
          fprintf( tac, "%s = %s %% %s\n", $$, $1, $3);
          
          char* rop = pop();
          char* lop = pop();
          
          if(lop[0] == '#') {
              char* r = assignReg();
              fprintf(ac, "MOV %s, %s\n", r, lop);
              lop = r;
          }
          
          fprintf(ac, "MOD %s, %s\n", lop, rop);
          push(lop);
          
          t_count++;
      }
    | expr EXP expr {
          strcpy($$, getTemp(t_count));
          fprintf( tac, "%s = %s ** %s\n", $$, $1, $3);
          
          char* rop = pop();
          char* lop = pop();
          
          if(lop[0] == '#') {
              char* r = assignReg();
              fprintf(ac, "MOV %s, %s\n", r, lop);
              lop = r;
          }
          
          fprintf(ac, "POW %s, %s\n", lop, rop);
          push(lop);
          
          t_count++;
      }
    | expr IDIV expr {
          strcpy($$, getTemp(t_count));
          fprintf( tac, "%s = %s // %s\n", $$, $1, $3);
          
          char* rop = pop();
          char* lop = pop();
          
          if(lop[0] == '#') {
              char* r = assignReg();
              fprintf(ac, "MOV %s, %s\n", r, lop);
              lop = r;
          }
          
          fprintf(ac, "IDIV %s, %s\n", lop, rop);
          push(lop);
          
          t_count++;
      }
    | NOT expr %prec NOT {
          strcpy($$, getTemp(t_count));
          fprintf( tac, "%s = !%s\n", $$, $2);
          
          char* op = pop();
          if(op[0] == '#') {
              char* r = assignReg();
              fprintf(ac, "MOV %s, %s\n", r, op);
              op = r;
          }
          
          fprintf(ac, "NOT %s\n", op);
          push(op);
          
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
          fprintf( tac, "%s = -%s\n", $$, $2);
          
          char* op = pop();
          if(op[0] == '#') {
              char* r = assignReg();
              fprintf(ac, "MOV %s, %s\n", r, op);
              op = r;
          }
          
          fprintf(ac, "NEG %s\n", op);
          push(op);
          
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
      NAME   { 
          strcpy($$, $1); 
          char* r = assignReg();
          fprintf(ac, "MOV %s, %s\n", r, $1);
          push(r);
      }
    | NUM    { 
          strcpy($$, $1); 
          char imm[10];
          sprintf(imm, "#%s", $1);
          push(imm);
      }
    ;

%%

int main()
{
    yyin = fopen("input.txt", "r");
    ac = fopen("AssemblyCode.txt", "w");
    tac = fopen("ThreeAdressCode.txt", "w");
    yyparse();
    fclose(ac);
    fclose(tac);
    return 0;
}