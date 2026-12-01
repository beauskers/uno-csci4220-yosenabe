%% Your code here

1 {target(X,Y,XX,YY) : area(XX,YY,A), X=XX ; target(X,Y,XX,YY) : area(XX,YY,A), Y=YY} 1 :- number(X,Y,N), cell(X,Y).

filled(A) :- target(X,Y,XX,YY), area(XX,YY,A).
:- area(X,Y,A), not filled(A).

#show target/4.