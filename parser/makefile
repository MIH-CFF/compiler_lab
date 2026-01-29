all: calc

calc: parser.tab.o lex.yy.o
	gcc parser.tab.o lex.yy.o -o calc

parser.tab.c parser.tab.h: parser.y
	bison -d parser.y

parser.tab.o: parser.tab.c
	gcc -c parser.tab.c

lex.yy.c: lexer.l parser.tab.h
	flex lexer.l

lex.yy.o: lex.yy.c
	gcc -c lex.yy.c

clean:
	del /Q *.o lex.yy.c parser.tab.c parser.tab.h calc
