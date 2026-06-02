%{
#include "compiler.tab.h"
#include <stdio.h>
#include <string.h>
void yyerror(char *s);
%}

%%
"int"           { return INT; }
"if"            { return IF; }
"else"          { return ELSE; }
"while"         { return WHILE; }
[a-zA-Z][a-zA-Z0-9]* { yylval.str = strdup(yytext); return ID; }
[0-9]+          { yylval.str = strdup(yytext); return NUM; }
"+"             { return '+'; }
"-"             { return '-'; }
"*"             { return '*'; }
"/"             { return '/'; }
"="             { return '='; }
">"             { return '>'; }
"<"             { return '<'; }
"("             { return '('; }
")"             { return ')'; }
"{"             { return '{'; }
"}"             { return '}'; }
";"             { return ';'; }
[ \t\n]         ; /* Ignore whitespace [cite: 16] */
"//".* ; /* Ignore single-line comments [cite: 16] */
.               { printf("Lexical Error: Unrecognized token '%s'\n", yytext); } /* [cite: 17, 18] */
%%

int yywrap() { return 1; }