%{
#include "calc.tab.h"
%}
%%
[0-9]+(\.[0-9]+)? { yylval.dval = atof(yytext); return NUMBER; }
[+] { return PLUS; }
[-] { return MINUS; }
[*] { return TIMES; }
[/] { return DIVIDE; }
[(] { return LPAREN; }
[)] { return RPAREN; }
[\n] { return NEWLINE; }
[ \t]+ { /* skip whitespace */ }
. { printf("Unknown char: %s\n", yytext); }
%%
int yywrap() { return 1; }