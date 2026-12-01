%% Your code here

%%Horizontal
validmove(X, Y, XX, YY) :- number(X, Y, N), area(XX, YY, A), X = XX.

%%Vertical

validmove(X, Y, XX, YY) :- number(X, Y, N), area(XX, YY, A), Y = YY.

%%Move Chosen
1 { target(X, Y, XX, YY) : validmove(X, Y, XX, YY) } 1 :- number(X, Y, N).

%%Check if space is occupied
occupied(A) :- target(_, _, XX, YY), area(XX, YY, A).

%%Check if each space has a number
:- area(_, _, A), not occupied(A).

%%Horizontal Paths
path(X,Y,C,Y) :- target(X,Y,XX,Y), cell(C,Y), X <= C, C <= XX.
path(X,Y,C,Y) :- target(X,Y,XX,Y), cell(C,Y), XX <= C, C <= X.

%%Vertical Paths
path(X,Y,X,C) :- target(X,Y,X,YY), cell(X,C), Y <= C, C <= YY.
path(X,Y,X,C) :- target(X,Y,X,YY), cell(X,C), YY <= C, C <= Y.

%%Paths can't share a cell
:- cell(CX,CY), #count { X,Y : path(X,Y,CX,CY) } > 1.

%%Check that total matches goal
:- goal(A,G), G != #sum{V,X,Y : target(X,Y,XX,YY), number(X,Y,V), area(XX,YY,A)}.

%%Print
#show target/4.