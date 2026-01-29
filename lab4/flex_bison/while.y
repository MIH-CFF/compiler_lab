%{
#include <stdio.h>
#include <stdlib.h>

void yyerror(const char *s);
int yylex();
extern FILE *yyin;
%}

%union {
    int num;
}

%token WHILE
%token LPAREN RPAREN LBRACE RBRACE
%token SEMICOLON ASSIGN
%token PLUS MINUS MUL DIV
%token EQ NE LT GT LE GE
%token <num> NUMBER
%token ID

%left PLUS MINUS
%left MUL DIV

%%

program:
    stmt_list
    ;

stmt_list:
      stmt_list stmt
    | stmt
    ;

stmt:
      while_stmt
    | assign_stmt SEMICOLON
    ;

while_stmt:
    WHILE LPAREN condition RPAREN LBRACE stmt_list RBRACE
    {
        printf("Parsing sucessful!\n");
    }
    ;

assign_stmt:
    ID ASSIGN expr
    ;

condition:
      expr LT expr
    | expr GT expr
    | expr LE expr
    | expr GE expr
    | expr EQ expr
    | expr NE expr
    ;

expr:
      expr PLUS expr
    | expr MINUS expr
    | expr MUL expr
    | expr DIV expr
    | LPAREN expr RPAREN
    | NUMBER
    | ID
    ;

%%

void yyerror(const char *s) {
    printf("Parse Error: %s\n", s);
}

int main() {

    FILE *fp = fopen("input.txt", "r");

    if (!fp) {
        printf("Error opening input.txt\n");
        return 1;
    }

    yyin = fp;
    yyparse();

    fclose(fp);
    return 0;
}
