%% Step 1: Enter the function with symbolic variables
syms x y z 
f = ((x^2 - 1) + (y^2 - 4) + (x^2 - 1)*(y^2 - 4)) / (x^2 + y^2 + 1)^2;

%% Step 2: Find first partial derivatives
fx = diff(f, x);
fy = diff(f, y);

%% Step 3: Solve for critical points (symbolically)
% We only pick the 3 real critical points manually, as in the instructions
xcr = [0, sqrt(3)/3, -sqrt(3)/3];
ycr = [0, 0, 0];

%% Step 4: Compute second partial derivatives
fxx = diff(fx, x);
fyy = diff(fy, y);
fxy = diff(fx, y);

%% Step 5: Compute the discriminant
d = fxx*fyy - fxy^2;

%% Step 6: Evaluate each critical points
for k = 1:3
    [xcr(k), ycr(k), subs(d, [x,y], [xcr(k),ycr(k)]),subs(fxx, [x,y], [xcr(k),ycr(k)])]
end
disp('There is a saddle point at (0,0) and relative minimums at (√3/3,0,f(√3/3,0)) and (-√3/3,0,f(-√3/3,0))')
[xx, yy] = meshgrid(-3: .1: 3, -3: .1: 3);
% Convert symbolic function to numeric function handle
ffun = matlabFunction(f);

% Create grid
[xx, yy] = meshgrid(-3:0.1:3, -3:0.1:3);
zz = ffun(xx, yy);

% Contour plot
contour(xx, yy, zz, 30)
xlabel('x'); ylabel('y');
title('Contour plot of f(x,y)');
colorbar;
%% Part 1: g(x, y)
syms x y
g = ...  % <-- replace with the actual g(x,y) function

% First partial derivatives
gx = diff(g, x);
gy = diff(g, y);

% Solve for critical points (symbolically)
[xcr, ycr] = solve([gx==0, gy==0], [x, y]);

% Convert to numeric if needed
xcr = double(xcr);
ycr = double(ycr);

% Second partial derivatives
gxx = diff(gx, x);
gyy = diff(gy, y);
gxy = diff(gx, y);

% Discriminant
d = gxx*gyy - gxy^2;

% Classify and display
for k = 1:length(xcr)
    xc = xcr(k); yc = ycr(k);
    d_val = subs(d, [x,y], [xc,yc]);
    gxx_val = subs(gxx, [x,y], [xc,yc]);
    
    if d_val > 0 && gxx_val > 0
        type = 'Relative minimum';
    elseif d_val > 0 && gxx_val < 0
        type = 'Relative maximum';
    elseif d_val < 0
        type = 'Saddle point';
    else
        type = 'Inconclusive';
    end
    
    disp(['Critical point at (', num2str(xc), ',', num2str(yc), '): ', type])
end

% Contour plot for verification
gfun = matlabFunction(g);
[xx, yy] = meshgrid(-3:0.1:3, -3:0.1:3);  % adjust range as needed
zz = gfun(xx, yy);
contour(xx, yy, zz, 30)
xlabel('x'); ylabel('y'); title('Contour of g(x,y)')
hold on
plot(xcr, ycr, 'ro', 'MarkerSize', 8, 'LineWidth', 2)
hold off