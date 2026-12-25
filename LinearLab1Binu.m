A = [4 -3; 2 1; 0 6];
B = [1 2 4; 2 4 1; 0 1 5];
C = [5; 8; 7];
disp("A")
disp(A);
disp("A-2nd row")
disp(A(2, :));
disp("A - (3,2)")
disp(A(3,2));
disp("B-third columns")
disp(B(:,3));
disp("B-first two columns")
disp(B(:,1:2));
disp("A-last two rows")
disp(A(2:3,:));


D = A;


D(1,1) = 12;


D(3,2) = -8;


E = [D C];
disp('Matrix E column-wise combines D with matrix C.');


F = [D B];
disp('Matrix F row-wise combines D and B.');


G = [E; B];
disp('Matrix G stacks E on top of B.');


c1 = [0; -1; 3; 5];
c2 = [4; -2; 0; 7];


H = [c1 c2];


K = [c1(:,1) c1(:,1) c2];


r1 = [2 -1 5];
r2 = [7 9 -3];

M = [r1; r2];


disp('3*r1 multiplies each element of r1 by 3:');
disp(3*r1);


disp('r1 + r2 adds the elements of r1 and r2:');
disp(r1 + r2);


disp('3x3 Matrix formed by stacking r1, r1-r2, and r2:');
disp([r1 ; r1 - r2 ; r2]);



A1 = [1 1; 1 -2];
b1 = [600; 0];
sol1 = linsolve(A1, b1);
disp('Money system Solution:');
disp(['x1 = ' num2str(sol1(1)) ', x2 = ' num2str(sol1(2))]);


A2 = [4 10; 0.35 0.25];
b2 = [3600; 127.5];
sol2 = linsolve(A2, b2);
disp('Solution for cupcakes and cookies:');
disp(['x1 = ' num2str(sol2(1)) ', x2 = ' num2str(sol2(2))]);


A3 = [1 1 -1; 0 2 -1; 1 1 1];
b3 = [0; -5; 50];
sol3 = linsolve(A3, b3);
disp('Solution for pipe lengths:');
disp(['x1 = ' num2str(sol3(1)) ', x2 = ' num2str(sol3(2)) ', x3 = ' num2str(sol3(3))]);
