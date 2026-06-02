%{
#include "ctrl.tab.h"
#include <string.h>
#include <stdio.h>
#include <stdlib.h>
%}

%%
[0-9]+(\.[0-9]+)?   { yylval.dval = atof(yytext); return NUMBER; }

"if"                { return IF_KW; }
"while"             { return WHILE_KW; }

[a-zA-Z_][a-zA-Z0-9_]* { yylval.sval = strdup(yytext); return IDENT; }

"==" { return EQ; }
"!=" { return NEQ; }
"<=" { return LEQ; }
">=" { return GEQ; }
"<"  { return LT; }
">"  { return GT; }

"+"  { return PLUS; }
"-"  { return MINUS; }
"*"  { return TIMES; }
"/"  { return DIVIDE; }

"("  { return LPAREN; }
")"  { return RPAREN; }
"{"  { return LBRACE; }
"}"  { return RBRACE; }

[ \t\n]+  { /* skip */ }

. { printf("Unknown: %s\n", yytext); }
%%

int yywrap() { return 1; }