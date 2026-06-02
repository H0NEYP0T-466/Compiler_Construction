%{
#include <stdio.h>
#include <stdlib.h>
void yyerror(const char *s);
int yylex();
%}
%union { double dval; }
%token <dval> NUMBER
%token PLUS MINUS TIMES DIVIDE LPAREN RPAREN NEWLINE
4 M.Fezan | Fall-23-BSCS-466
%type <dval> expr
%left PLUS MINUS
%left TIMES DIVIDE
%right UMINUS
%%
program : program expr NEWLINE { printf("= %.6g\n", $2); }
 | /* empty */
 ;
expr : expr PLUS expr { $$ = $1 + $3; }
 | expr MINUS expr { $$ = $1 - $3; }
 | expr TIMES expr { $$ = $1 * $3; }
 | expr DIVIDE expr { $$ = $1 / $3; }
 | MINUS expr %prec UMINUS { $$ = -$2; }
 | LPAREN expr RPAREN { $$ = $2; }
 | NUMBER { $$ = $1; }
 ;
%%
void yyerror(const char *s) { fprintf(stderr, "Error: %s\n", s); }
int main() { return yyparse(); }
