% mostrar(L) : printa os elementos da lista L.
 mostrar([]). 
 mostrar([X|Y]) :- write(X), write('',''), mostrar(Y).   
 
 
 %membro(X,L) : o item X é membro da lista L. Vamos verificar como deduzir se X é membro da lista L
 
 membro(X,[X|_]). %se o item X é membro da cabeça, retornamos verdade! (Fato)
 membro(X,[_|Y]) :- membro(X,Y). %vou verificar se o item X é membro da cauda e não da cabeça.
 
 % attach(A,B,C): A anexado com B é a lista C. Vamos verificar como deduzir se C é anexo de A e B!
 
 attach([], B, B). %Anexar uma lista vazia a outra lista B dá B. Então é verdade! (Fato)
 attach([X|A], B, [X|C]) :- attach(A, B, C). %Anexar uma lista que tem cabeca X, vai resultar uma lista com cabeca X. Dessa forma, precisamos,
 											%verificar o anexo de A com B dando C.
 