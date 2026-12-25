% Clear the workspace and command window for a clean start
clear
clc

figure;

% --- First Curve: Horizontal Line ---
t = linspace(0,5,100); % shorter domain
x = t;
y = -5*ones(size(t));
z = zeros(size(t));

plot3(x, y, z, 'b', 'LineWidth', 2);
hold on;

% --- Second Curve: Parabola starting where line ends ---
t = linspace(0,8,100);
x = t + 5;              % shift so parabola starts at x=5
y = (t/4).^2 - 5;       % shifted down so it connects at y=-5
z = 0.2*t;              % add some elevation (z grows)

plot3(x, y, z, 'r', 'LineWidth', 2);

% --- Formatting ---
title('Connected 3D Roller Coaster Segments');
xlabel('X-axis');
ylabel('Y-axis');
zlabel('Z-axis');
legend('Line', 'Parabola');
grid on;
axis equal;
view(30, 45);