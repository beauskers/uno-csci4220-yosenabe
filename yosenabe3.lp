%% Your code here

1 {target(X,Y,XX,YY) : area(XX,YY,A), X=XX ; target(X,Y,XX,YY) : area(XX,YY,A), Y=YY} 1 :- number(X,Y,N), cell(X,Y).

filled(A) :- target(X,Y,XX,YY), area(XX,YY,A).
:- area(X,Y,A), not filled(A).

path(X,Y,X_,Y_) :- target(X,Y,XX,YY), cell(X_,Y_), X=XX, XX=X_, Y<=Y_, Y_<=YY.
path(X,Y,X_,Y_) :- target(X,Y,XX,YY), cell(X_,Y_), X=XX, XX=X_, Y>=Y_, Y_>=YY. 
path(X,Y,X_,Y_) :- target(X,Y,XX,YY), cell(X_,Y_), X<=X_, X_<=XX, Y=Y_, Y_=YY.
path(X,Y,X_,Y_) :- target(X,Y,XX,YY), cell(X_,Y_), X>=X_, X_>=XX, Y=Y_, Y_=YY.
:- path(X,Y,X_,Y_), path(X1,Y1,X_,Y_), X!= X1.
:- path(X,Y,X_,Y_), path(X1,Y1,X_,Y_), Y!= Y1.

#show target/4.