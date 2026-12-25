%Bruzz Express v.67%
clear
clc

figure;

%Helix Curve 1%
t = linspace(0, 8 .* pi);
x =-sin(t);
y = 1-cos(t/8);
z = -cos(t)+1;
plot3(x,y,z, 'r','LineWidth', 2);
hold on;

%line%
t = linspace(0, 1);
x =t;
y = 0;
z = 0;
plot3(x,y,z,'b', 'LineWidth', 2);
hold on; 
grid on;

%Helix Curve 1%

t = linspace(pi/2, pi, 100);
x = 4 * cos(t);
y = 2 * sin(t);
z = zeros(size(t)); % z is always 0
plot3(x, y, z, 'm', 'LineWidth', 2);
hold on;
grid on;
figure;
plot3(x, y, z, 'mk', 'LineWidth', 2);
grid on;
xlabel('X');
ylabel('Y');
zlabel('Z');
title('Parametric Curve: (4cos(t), 2sin(t), 0)');

%Helix Curve 1%

t = linspace(0, 1, 100);
x = -4 * ones(size(t)); % x is constant
y = -t;
z = zeros(size(t));     % z is always 0
plot3(x, y, z, 'g', 'LineWidth', 2);
grid on;
xlabel('X');
ylabel('Y');
zlabel('Z');
title('Parametric Curve: (-4, -t, 0)');

%Varibles%
a = (8/5)-(6*sin(atan(2*sqrt(29)/145)/3)/5); % 1.57035 %
b = 3*((a.^5) + (6*a^4) + (11*a^3) - (6*a^2)); % 2.59179210788 %

t = linspace(0, a, 100);
x = -4;
y = -t - 1;
z = 3*(t.^5+6*t.^4+11*t.^3-6*t.^2); % z is always 0
plot3(x, y, z, 'd', 'LineWidth', 2);
hold on;
grid on;
figure;

t = linspace(0, pi, 100);
x = cos(t)-3;
y = -sin(t)-a-1;
z = b; % z is always 0
plot3(x, y, z, 'ma', 'LineWidth', 2);
hold on;
grid on;
figure;

t = linspace(0, a-1, 100);
x = -2;
y = t-a+1;
z = b; % z is always 0
plot3(x, y, z, 'mb', 'LineWidth', 2);
hold on;
grid on;
figure;


t = linspace(0, 10*pi, 100);
x = 1-cos(t/10)-2;
y = sin(t/2)-2;
z = -cos(t)+1+b; % z is always 0
plot3(x, y, z, 'mc', 'LineWidth', 2);
hold on;
grid on;
figure;


t = linspace(pi/2, 3*pi/2, 100);
x = zeros(size(t));
y = cos(t)-2;
z = sin(t)+1+b; % z is always 0
plot3(x, y, z, 'md', 'LineWidth', 2);
hold on;
grid on;
figure;

t = linspace(pi, 3*pi/2, 100);
x = sin(t)+1;
y = -cos(t)-2;
z = b-2; % z is always 0
plot3(x, y, z, 'me', 'LineWidth', 2);
hold on;
grid on;
figure;


t = linspace(pi/2, 3*pi/2, 100);
x = -((b-2)/2).*cos(t)+1;
y = -1;
z = (b-2)/2 .* sin(t) + (b-2)/2; % z is always 0
plot3(x, y, z, 'mf', 'LineWidth', 2);
hold on;
grid on;
figure;


t = linspace(0, pi, 100);
x = -0.25 .* sin(t);
y = 0.25 .* cos(t);
z = zeros(size(t)); % z is always 0
plot3(x, y, z, 'mg', 'LineWidth', 2);
hold on;
grid on;
figure;

t = linspace(0, pi, 100);
x = 0.25 .* sin(t)+1;
y = 0.25 .* cos(t)-.25;
z = zeros(size(t)); % z is always 0
plot3(x, y, z, 'mh', 'LineWidth', 2);
hold on;
grid on;
figure;