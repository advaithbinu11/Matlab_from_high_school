% Clear workspace and command window
clear
clc

figure
hold on % Hold the plot to overlay multiple curves

%% --- Plot 1: Straight line along X ---
t1 = linspace(-10, 10);
x1 = t1;
y1 = -5*ones(size(t1));
z1 = zeros(size(t1));
plot3(x1, y1, z1, 'b', 'LineWidth', 2);

%% --- Plot 2: Quadratic curve in XY-plane ---
t2 = linspace(0, 1);
x2 = t2 + 10;
y2 = (t2 ./ 4).^2 - 5;
z2 = 200 .* (t2 .^ (3/100));
plot3(x2, y2, z2, 'r', 'LineWidth', 2);

%% --- Plot 3: 3D Spiral ---
t3 = linspace(4*pi, 13*pi);
x3 = t3 .* 5 .* cos(t3);
y3 = t3 .* 5 .* sin(t3);
z3 = 6*t3-24*pi;
plot3(x3, y3, z3, 'g', 'LineWidth', 2);

%% --- Customize plot ---
title('Three 3D Curves');
xlabel('X-axis');
ylabel('Y-axis');
zlabel('Z-axis');
view(30, 45);
legend('Line', 'Quadratic', '3D Spiral');

grid on
axis equal