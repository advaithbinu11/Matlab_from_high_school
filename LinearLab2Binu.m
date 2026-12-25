A = [5 -2 1; 1 0 4; -3 7 2];

B = [2 2 3; -1 4 1; 5 -3 0];

C = [1 -1 2; 0 1 4; -5 3 6];

D = [-1 2 3; 0 4 5];

x = [-2; 3; 1];

disp(A + B);
disp('B - D cannot be computed because dimensions do not match.');
disp(A * B);

disp(B * A);
disp('D * C cannot be computed because dimensions do not match.');
disp(C');
disp(C * x);

disp(x' * x); 
disp(x * x');
disp(((A - B) * x)');
disp(A^2);

disp(A * A);
disp(6 * D);
disp(5 * A - 3 * B);

A = [1 3; 2 4; 3 1];
B = [-1 2; 4 -2; 7 -1];

disp(A .* B);
disp(A ./ B);

disp(A .^ 3);

A = [-7.5 8.0 16.0; -2.0 2.5 4.0; -2.0 2.0 4.5];
X = [4; 1; 1];
r = (A * X) ./ X;

r = r(1);
disp(r);
disp(A * X - r * X);
disp(A^2 * X - r * X);


p = @(x) 2 * x.^3 - x + 1;
x_vals = -2:0.1:2;
y = p(x_vals);
plot(x_vals, y);
title('p(x) = 2x^3 - x + 1');
xlabel('x');
ylabel('p(x)');

A = [1 0 0 0; 2 3 0 0; 4 5 6 0; 7 8 9 0];
disp(2 * A^3 - A + eye(4));

p = @(x) x.^4 - 2*x.^3 + 2;
x_vals = -1:0.1:3;
y = p(x_vals);
plot(x_vals, y);
title('p(x) = x^4 - 2x^3 + 2');
xlabel('x');
ylabel('p(x)');

A = [1 2; 3 4];
disp(A^4 - 2*A^3 + 2 * eye(2));


A = [5 -8 -1; 4 -7 -4; 0 0 4];
polyA = poly(A);
disp(polyA);
disp(A^3 + polyA(2) * A^2 + polyA(3) * A + polyA(4) * eye(3));

A = [7 -4 0; 8 -5 0; -4 4 3];
polyA = poly(A);
disp(polyA);
disp(A^3 + polyA(2) * A^2 + polyA(3) * A + polyA(4) * eye(3));