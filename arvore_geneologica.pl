
 /* Miguel é homem, etc*/
 homem(miguel).
 homem(arthur).
 homem(henrique).
 homem(pedro).
 homem(joao).
 homem(jose).
 /* Maria é mulher, etc*/
 mulher(maria).
 mulher(valentina).
 mulher(laura).
 mulher(larissa).
  
 /* Miguel é um dos pais de Laura*/
 pais_de(miguel,laura).
 pais_de(miguel,larissa).
 /* Maria é um dos pais de Laura*/
 pais_de(maria, laura).
 pais_de(maria, larissa).
 pais_de(arthur,pedro).
 pais_de(valentina, pedro).
 pais_de(laura, joao).
 pais_de(henrique, joao).
 pais_de(larissa, jose).
 pais_de(pedro, jose).


                         /* Regras */
 /* X é pai de Y, se X é homem e X é um dos pais de Y. 
  * Para isso, homem(X) deve ser verdade e pais_de(X,Y) deve ser verdade*/
 
 pai_de(X,Y):- homem(X),
     pais_de(X,Y).
 
 /* X é mãe de Y, se X é mulher e X é um dos pais de Y. 
  * Para isso, mulher(X) deve ser verdade e pais_de(X,Y) deve ser verdade*/ 
 mae_de(X,Y):- mulher(X),
     pais_de(X,Y).
 
 /* X é avô de Y, se X é homem e X é um dos pais de Z e Z é um dos pais de Y! 
  * Para isso, homem(X) deve ser verdade e pais_de(X,Z) deve ser verdade e pais_de(Z,Y) deve ser verdade*/ 
 avô_de(X,Y):- homem(X),
     pais_de(X,Z),
     pais_de(Z,Y).
 
  /* X é avó de Y, se X é mulher e X é um dos pais de Z e Z é um dos pais de Y! 
  * Para isso, mulher(X) deve ser verdade e pais_de(X,Z) deve ser verdade e pais_de(Z,Y) deve ser verdade*/ 
 avó_de(X,Y):- mulher(X),
     pais_de(X,Z),
     pais_de(Z,Y).
 
  /* X é irmã de Y, se X é mulher e P é pai de Y e P é pai de X e X é diferente de Y! 
  * Para isso, mulher(X) deve ser verdade e pai_de(P,Y) deve ser verdade e pai_de(P,Y) deve ser verdade*/  
 irma_de(X,Y):-
     mulher(X),
     pai_de(P, Y), pai_de(P,X),X \= Y.
 
 