/*
 * Practical 8: Postfix Expression Evaluation
 * Student Name: Salim Ansari | PRN: 24070521005 | Batch: A1
 */

%{
#include <stdio.h>
#include <stdlib.h>
#include <math.h>

int yylex(void);
void yyerror(char *s);
%}

%token NUMBER

%%
stmt: expr '\n' { printf("Result: %d\n", $1); }
    |
    ;

expr: NUMBER          { $$ = $1; }
    | expr expr '+'   { $$ = $1 + $2; }
    | expr expr '-'   { $$ = $1 - $2; }
    | expr expr '*'   { $$ = $1 * $2; }
    | expr expr '/'   { if ($2 == 0) { yyerror("Division by zero"); } else { $$ = $1 / $2; } }
    | expr expr '%'   { if ($2 == 0) { yyerror("Modulo by zero"); } else { $$ = $1 % $2; } }
    | expr expr '^'   { $$ = (int)pow($1, $2); }
    ;

%%

void yyerror(char *s) {
    printf("Error: %s\n", s);
    exit(0);
}

int main() {
    printf("Enter Postfix Expression:\n");
    yyparse();
    return 0;
}
