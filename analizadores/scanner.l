%{
    //Flex (analizador lexico)
    #include "parser.hpp"

    int linea = 1;
%}

op [-+*/();{}?:]
num 0|[1-9][0-9]*
wsp [\t]
input ">>"
output "<<"
select "?:"
impl "->"
or "or"
and "and"
igual "="
desigual "!="
not "not"
true "true"
false "false"
id [a-z][_a-z0-9]*'*
nl \n
%%
{wsp} ;
{op} return *yytext;
{nl} linea++;
       return -1;
{input} return _input;
{output} return _output;
{select} return _select;
{impl} return _impl;
{or} return _or;
{and} return _and;
{igual} return _igual;
{desigual} return _desigual;
{not} return _not;
{true} return _true;
{false} return _false;
{id} return _id;



<<EOF>> return 0;
%%

int yywrap(){return 1;}

 