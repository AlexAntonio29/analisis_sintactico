%{

    // Bison (analizador sintactico)
    #include <stdio.h>
    extern int yylex();
    int yyerror(const char *);

    extern int linea;
%}

%token _id

%%

/*Fila s*/
s: _id '{' stseq '}' ;


/*Fila stseq*/
stseq: 
    st stseq
    | /* lambda */
    ;


/*Fila st*/
st: 
    naming
    | input
    | output
    ;


/*Fila naming*/

naming:
    _id ':' exp ';'
    ;


/*input*/
input:
    ">>" _id ';'
    ;

/*output*/
output:
    "<<" exp ';'
    ;

/*exp*/
exp:
    argue '?' exp ':' exp
    | argue
    ;

/*argue*/
argue:
    prop "->" prop
    | prop
    ;

/*prop*/
prop:
    prop "or" clause
    |  clause 
    ;   

/*clause*/
clause:
    clause "and" equiv
    | equiv
    ;

/*equiv*/
equiv:
    atom '=' atom
    | atom "!=" atom
    | atom
    ;

/*atom*/
atom:
    "not" atom
    | '(' exp ')' 
    | "false" 
    | "true"
    | _id
    ;

 



%%

int yyerror(const char *c){

    printf("%i: %s\n", linea, c);

    return 0;

}