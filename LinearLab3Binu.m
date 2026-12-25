format rat;
disp("B(: ,4) = B(: ,4) − 4 * B(3, : )")
disp('This will try to subtract the 4th column of B by 4 times the 3rd row of B.')
A = [2 -1 1; 1 2 3; 3 0 -1];
B = [2 3 -1; -2 0 3; 1 -1 2];
C = [2 -3 4 2; 3 -4 -2 1; 4 5 1 -6; 1 -1 -2 -1];
I = eye(3);
M = [A I];

M(2,:) = M(2,:) - (1/2) * M(1,:);
M(3,:) = M(3,:) - (3/2) * M(1,:);
M(1,:) = M(1,:) * (1/2);
M(3,:) = M(3,:) - M(2,:) * 3;
M(2,:) = M(2,:) * (2/3);
M(1,:) = M(1,:) - M(2,:) + M(3,:);
M(3,:) = M(3,:) * (-1);

A_inv = M(:,4:6);   
disp('Inverse of A:');
disp(A_inv);

disp('A * A_inv:');
disp(A * A_inv);

I = eye(3);
M = [B I];

M(1,:) = M(1,:) / 2;
M(2,:) = M(2,:) + 2 * M(1,:);
M(3,:) = M(3,:) - M(1,:);
M(2,:) = M(2,:) / 3;
M(3,:) = M(3,:) + M(2,:);
M(1,:) = M(1,:) - 3 * M(2,:) + M(3,:);
M(3,:) = M(3,:) / 2;

B_inv = M(:,4:6);
disp('Inverse of B:');
disp(B_inv);

disp('B * B_inv:');
disp(B * B_inv);

I = eye(4);
M = [C I];

M(1,:) = M(1,:) / 2;
M(2,:) = M(2,:) - 3 * M(1,:);
M(3,:) = M(3,:) - 4 * M(1,:);
M(4,:) = M(4,:) - M(1,:);
M(2,:) = M(2,:) / -5;
M(3,:) = M(3,:) + 5 * M(2,:);
M(4,:) = M(4,:) + M(2,:);
M(3,:) = M(3,:) / 6;
M(4,:) = M(4,:) + 2 * M(3,:);
M(4,:) = M(4,:) / (-5);
M(3,:) = M(3,:) - M(4,:);
M(2,:) = M(2,:) + 2 * M(3,:);
M(1,:) = M(1,:) - 3 * M(4,:);

C_inv = M(:,5:8);
disp('Inverse of C:');
disp(C_inv);

disp('C * C_inv:');
disp(C * C_inv);

A_check = inv(A);
disp('MATLAB funct inv(A):');
disp(A_check);

B_check = B^-1;
disp('MATLAB operation B^-1:');
disp(B_check);

C_check = inv(C);
disp('MATLAB funct inv(C):');
disp(C_check);
