%5轴解析计算方法


clear;
J = [0.9278, 0, 0.3732, 34.4010;
     0.0641, 0.9851, -0.1593, -77.5492;
     -0.3676, 0.1717, 0.9140, 177.4753;
     0, 0, 0, 1];

% 尝试 Z-Y 顺序
m2 = atan2(J(2,1), J(1,1));
m1 = atan2(-J(3,1), sqrt(J(1,1)^2 + J(2,1)^2));

% 计算平移
Rz = [cos(m2), -sin(m2), 0;
       sin(m2), cos(m2), 0;
       0, 0, 1];
Ry = [cos(m1), 0, sin(m1);
       0, 1, 0;
       -sin(m1), 0, cos(m1)];
p_z_rotated = Rz * Ry * [0; 0; 178];
p_xy = J(1:3,4) - p_z_rotated;
x = p_xy(1);
y = p_xy(2);

disp(['x: ', num2str(x)]);
disp(['y: ', num2str(y)]);
disp(['m1 (deg): ', num2str(rad2deg(m1))]);
disp(['m2 (deg): ', num2str(rad2deg(m2))]);