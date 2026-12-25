% 1. 
format long
z = sqrt(2+3-(2/3))/(3^2-0.25*7);
z
% 2.
x = [-1;0;1;2;3;4]
x.^3 + 2 * x.^2 - (1/2) .* x + 3 - sin(x)
% 3.
syms x y z a b c
A = [a,b,1;0,1,c;x,0,0]
% 4.
y = (4 * sin(x) + x ^ (2/3))/(sqrt(cos(x)))
diff(y, 3)
% 5.
f(x) = (sin(x))^2/x^2
int(f,-1,5)
% 6. 
f(x) = a*x^2 + b * x - (c / x)
subs(f, [x,a,b,c], [2, 3, -2, 1.5])
% 7.
syms y r k t C
f = log(y) - log(r-y)-k*t-C
solve(f,y)
% 8.
x = linspace(-2, 5, 51)
y = cos(x.^3)
plot(x,y)

% 9.
x = linspace(-1,6,51)
y = x.^2 + x +3
plot(x,y)
xlabel ('t, time after class starts')
ylabel('p, my energy')
title('Calc Class Energy Graph')