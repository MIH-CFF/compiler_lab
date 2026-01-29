grammar Arithmetic;

// Entry
parse
    : expr EOF
    ;

// Expression rules with precedence
expr
    : <assoc=right> expr '^' expr   
    | expr ('*' | '/') expr         
    | expr ('+' | '-') expr         
    | '(' expr ')'                 
    | NUMBER                        
    | ID                            
    ;

// Lexer rules
NUMBER
    : DIGIT+ ('.' DIGIT+)?
    ;

ID
    : [a-zA-Z_] [a-zA-Z_0-9]*
    ;

fragment DIGIT
    : [0-9]
    ;

WS
    : [ \t\r\n]+ -> skip
    ;
