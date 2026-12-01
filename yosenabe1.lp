%% Your code here

%%Horizontal
validmove(X, Y, XX, YY) :- number(X, Y, N), area(XX, YY, A), X = XX.

%%Vertical

validmove(X, Y, XX, YY) :- number(X, Y, N), area(XX, YY, A), Y = YY.

%%Move Chosen
1 { target(X, Y, XX, YY) : validmove(X, Y, XX, YY) } 1 :- number(X, Y, N).

#show target/4.