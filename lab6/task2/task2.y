%{
#include <stdlib.h>
#include <stdio.h>
#include <string.h>
#include <math.h>

extern FILE* yyin;
int yylex(void);
FILE *tac;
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
    ;

expr:
      expr '+' expr {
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
    | expr '^' expr {
          strcpy($$, getTemp(t_count));
          fprintf( tac, "%s = pow(%s, %s)\n", $$, $1, $3);
          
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
    | SQRT '(' expr ')' {
          strcpy($$, getTemp(t_count));
          fprintf( tac, "%s = sqrt(%s)\n", $$, $3);
          
          char* op = pop();
          if(op[0] == '#') {
              char* r = assignReg();
              fprintf(ac, "MOV %s, %s\n", r, op);
              op = r;
          }
          
          fprintf(ac, "SQRT %s\n", op);
          push(op);
          
          t_count++;
      }
    | LOG '(' expr ')' {
          strcpy($$, getTemp(t_count));
          fprintf( tac, "%s = log(%s)\n", $$, $3);
          
          char* op = pop();
          if(op[0] == '#') {
              char* r = assignReg();
              fprintf(ac, "MOV %s, %s\n", r, op);
              op = r;
          }
          
          fprintf(ac, "LOG %s\n", op);
          push(op);
          
          t_count++;
      }
    | EXP '(' expr ')' {
          strcpy($$, getTemp(t_count));
          fprintf( tac, "%s = exp(%s)\n", $$, $3);
          
          char* op = pop();
          if(op[0] == '#') {
              char* r = assignReg();
              fprintf(ac, "MOV %s, %s\n", r, op);
              op = r;
          }
          
          fprintf(ac, "EXP %s\n", op);
          push(op);
          
          t_count++;
      }
    | SIN '(' expr ')' {
          strcpy($$, getTemp(t_count));
          fprintf( tac, "%s = sin(%s)\n", $$, $3);
          
          char* op = pop();
          if(op[0] == '#') {
              char* r = assignReg();
              fprintf(ac, "MOV %s, %s\n", r, op);
              op = r;
          }
          
          fprintf(ac, "SIN %s\n", op);
          push(op);
          
          t_count++;
      }
    | COS '(' expr ')' {
          strcpy($$, getTemp(t_count));
          fprintf( tac, "%s = cos(%s)\n", $$, $3);
          
          char* op = pop();
          if(op[0] == '#') {
              char* r = assignReg();
              fprintf(ac, "MOV %s, %s\n", r, op);
              op = r;
          }
          
          fprintf(ac, "COS %s\n", op);
          push(op);
          
          t_count++;
      }
    | TAN '(' expr ')' {
          strcpy($$, getTemp(t_count));
          fprintf( tac, "%s = tan(%s)\n", $$, $3);
          
          char* op = pop();
          if(op[0] == '#') {
              char* r = assignReg();
              fprintf(ac, "MOV %s, %s\n", r, op);
              op = r;
          }
          
          fprintf(ac, "TAN %s\n", op);
          push(op);
          
          t_count++;
      }
    | ABS '(' expr ')' {
          strcpy($$, getTemp(t_count));
          fprintf( tac, "%s = abs(%s)\n", $$, $3);
          
          char* op = pop();
          if(op[0] == '#') {
              char* r = assignReg();
              fprintf(ac, "MOV %s, %s\n", r, op);
              op = r;
          }
          
          fprintf(ac, "ABS %s\n", op);
          push(op);
          
          t_count++;
      }
    | POW '(' expr ',' expr ')' {
          strcpy($$, getTemp(t_count));
          fprintf( tac, "%s = pow(%s, %s)\n", $$, $3, $5);
          
          char* op2 = pop();
          char* op1 = pop();
          
          if(op1[0] == '#') {
              char* r = assignReg();
              fprintf(ac, "MOV %s, %s\n", r, op1);
              op1 = r;
          }
          
          fprintf(ac, "POW %s, %s\n", op1, op2);
          push(op1);
          
          t_count++;
      }
    | '(' expr ')' {
          strcpy($$, $2);
      }
    | NAME {
          strcpy($$, $1);
          char* r = assignReg();
          fprintf(ac, "MOV %s, %s\n", r, $1);
          push(r);
      }
    | DOUBLE {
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