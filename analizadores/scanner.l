%{
    //Flex (analizador lexico)
    #include "parser.hpp"

    int linea = 1;
%}

op [-+*/();]
num 0|[1-9][0-9]*
wsp [\t]
id [a-z][_a-z0-9]*'*
nl \n
%%
{wsp} ;
{op} return *yytext;
{nl} linea++;
       return -1;
{id} return _id;

<<EOF>> return 0;
%%

int yywrap(){return 1;}

 