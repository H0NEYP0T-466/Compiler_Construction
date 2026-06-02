%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
void yyerror(const char *s) { fprintf(stderr, "Error: %s\n", s); }
int yylex();
%}
%union { double dval; int ival; char *sval; }
%token <dval> NUMBER
%token <sval> IDENT
%token IF_KW WHILE_KW
%token PLUS MINUS TIMES DIVIDE LPAREN RPAREN LBRACE RBRACE
%token EQ NEQ LT GT LEQ GEQ
%type <dval> expr
%type <ival> cond
%left PLUS MINUS
%left TIMES DIVIDE
%%
program : stmts ;
stmts : stmts stmt | /* empty */ ;
stmt : if_stmt | while_stmt ;
if_stmt : IF_KW LPAREN cond RPAREN LBRACE nested_stmts RBRACE
 { printf("Valid IF condition\n"); }
 ;
while_stmt : WHILE_KW LPAREN cond RPAREN LBRACE nested_stmts RBRACE
 { printf("Valid Nested Statement\n"); }
 ;
nested_stmts : nested_stmts if_stmt
 | nested_stmts while_stmt
 | /* empty */
 ;
cond : expr EQ expr { $$ = ($1 == $3); }
 | expr NEQ expr { $$ = ($1 != $3); }
 | expr LT expr { $$ = ($1 < $3); }
 | expr GT expr { $$ = ($1 > $3); }
 | expr LEQ expr { $$ = ($1 <= $3); }
 | expr GEQ expr { $$ = ($1 >= $3); }
 ;
expr : expr PLUS expr { $$ = $1 + $3; }
 | expr MINUS expr { $$ = $1 - $3; }
 | expr TIMES expr { $$ = $1 * $3; }
 | expr DIVIDE expr { $$ = ($3 == 0) ? 0 : $1 / $3; }
 | NUMBER { $$ = $1; }
 | IDENT { $$ = 0; free($1); }
 ;
%%
int main() { return yyparse(); }