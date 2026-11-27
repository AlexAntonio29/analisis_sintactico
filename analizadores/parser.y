%{

    // Bison (analizador sintactico)
    #include <stdio.h>
    extern int yylex();
    int yyerror(const char *);

    extern int linea;
%}

%token _id
%token _input _output _select _impl _or _and _igual _desigual _not _true _false

%%

/*Fila s*/
s: 
    _id '{' stseq '}' 
    ;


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
    _input _id ';'
    ;

/*output*/
output:
    _output exp ';'
    ;

/*exp*/
exp:
    argue '?' exp ':' exp
    | argue
    ;

/*argue*/
argue:
    prop _impl prop
    | prop
    ;

/*prop*/
prop:
    prop _or clause
    |  clause 
    ;   

/*clause*/
clause:
    clause _and equiv
    | equiv
    ;

/*equiv*/
equiv:
    atom _igual atom
    | atom _desigual atom
    | atom
    ;

/*atom*/
atom:
    _not atom
    | '(' exp ')' 
    | _false
    | _true
    | _id
    ;

 



%%

int yyerror(const char *c){

    printf("%i: %s\n", linea, c);

    return 0;

}