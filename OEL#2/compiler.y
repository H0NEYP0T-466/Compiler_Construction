%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void yyerror(char *s);
int yylex();

/* Symbol Table for Semantic Analysis */
char symbol_table[100][20];
int symbol_count = 0;

int is_declared(char *name) {
    for (int i = 0; i < symbol_count; i++) {
        if (strcmp(symbol_table[i], name) == 0) return 1;
    }
    return 0;
}

void add_symbol(char *name) {
    if (is_declared(name)) {
        printf("Semantic Error: Duplicate declaration of '%s'\n", name);
    } else {
        strcpy(symbol_table[symbol_count++], name);
        printf("Valid Declaration: %s\n", name);
    }
}

/* TAC Generation Utilities */
int temp_count = 1;
int label_count = 1;

char* new_temp() {
    char *temp = (char*)malloc(10);
    sprintf(temp, "t%d", temp_count++);
    return temp;
}

char* new_label() {
    char *label = (char*)malloc(10);
    sprintf(label, "L%d", label_count++);
    return label;
}
%}

%union {
    char *str;
}

%token <str> ID NUM INT IF ELSE WHILE
%type <str> expr cond if_prefix

/* Resolving Dangling Else and Operator Precedence */
%nonassoc LOWER_THAN_ELSE
%nonassoc ELSE
%right '='
%left '>' '<'
%left '+' '-'
%left '*' '/'

%%
program: stmts ;

stmts: stmt stmts | stmt ;

stmt: decl | assign | if_stmt | while_stmt | '{' stmts '}' ;

decl: INT ID ';' { add_symbol($2); } ;

assign: ID '=' expr ';' {
    if (!is_declared($1)) {
        printf("Semantic Error: Variable '%s' undeclared\n", $1);
    } else {
        printf("%s = %s\n", $1, $3);
    }
} ;

expr: expr '+' expr { $$ = new_temp(); printf("%s = %s + %s\n", $$, $1, $3); }
    | expr '-' expr { $$ = new_temp(); printf("%s = %s - %s\n", $$, $1, $3); }
    | expr '*' expr { $$ = new_temp(); printf("%s = %s * %s\n", $$, $1, $3); }
    | expr '/' expr { $$ = new_temp(); printf("%s = %s / %s\n", $$, $1, $3); }
    | '(' expr ')'  { $$ = $2; }
    | ID { 
        if (!is_declared($1)) printf("Semantic Error: '%s' undeclared\n", $1); 
        $$ = $1; 
      }
    | NUM { $$ = $1; }
    ;

cond: expr '>' expr { $$ = new_temp(); printf("%s = %s > %s\n", $$, $1, $3); }
    | expr '<' expr { $$ = new_temp(); printf("%s = %s < %s\n", $$, $1, $3); }
    ;

/* --- THE FIX: Shared IF Prefix --- */
if_prefix: IF '(' cond ')' {
    char *l1 = new_label();
    char *l2 = new_label();
    printf("if %s goto %s\ngoto %s\n%s: ", $3, l1, l2, l1);
    $$ = l2; /* Pass the false-jump label forward */
} ;

/* IF Logic using the shared prefix */
if_stmt: if_prefix stmt %prec LOWER_THAN_ELSE {
    printf("%s: \n", $1); 
}
| if_prefix stmt ELSE {
    char *l3 = new_label();
    printf("goto %s\n%s: ", l3, $1);
    $<str>$ = l3;
} stmt {
    printf("%s: \n", $<str>4); 
} ;

/* WHILE Logic */
while_stmt: WHILE {
    char *l1 = new_label();
    printf("%s: ", l1);
    $<str>$ = l1;
} '(' cond ')' {
    char *l2 = new_label();
    printf("if %s goto %s\n", $4, l2);
    char *l3 = new_label();
    printf("goto %s\n%s: ", l3, l2);
    $<str>$ = l3;
} stmt {
    printf("goto %s\n%s: \n", $<str>2, $<str>6);
} ;

%%

void yyerror(char *s) {
    fprintf(stderr, "Syntax Error: %s\n", s);
}

int main() {
    printf("--- Mini Compiler Simulation ---\n");
    yyparse();
    return 0;
}