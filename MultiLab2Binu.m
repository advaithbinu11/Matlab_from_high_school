%1
t = linspace(0, 10*pi);
x=t.*cos(t);
y=t.*sin(t);
z=t;
plot3(x,y,z);
%% 2
[X, Y] = meshgrid(-5:0.05:5, -5:5)
Z = 3 .* sin(X) + Y .^ 2;
surf(X,Y,Z)
%% 3
[x, y] = meshgrid(-15:0.05:15, -15:15)
f = x .^ 3 -2 .* x .* y .^2 + y .^ 2;
surf(x,y,f);x