
clear;
syms x y m1 m2;
x=10;
y=20;
m1=10;
m2=20;
% 定义原矩阵
T1 = transl(x, y, 0);
R1 = troty(m1);
R2 = trotz(m2);
T2 = transl(0, 0, 178);
J = T1 * R1 * R2 * T2;

% 计算逆矩阵
J_inv = transl(0, 0, -178) * trotz(-m2) * troty(-m1) * transl(-x, -y, 0);

% 验证 J * J_inv = I
I = simplify(J * J_inv);  % 应得到单位矩阵
disp('验证结果 (应为单位矩阵):');
disp(I);