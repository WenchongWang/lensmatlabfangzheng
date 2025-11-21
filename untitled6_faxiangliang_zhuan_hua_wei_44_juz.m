% 输入数据
close all
clear
clc
point = [32.298; -77.66; 40.495];
direction = [-0.363507580; 0.166776346; -0.916541265];

% 归一化方向向量(Z轴)
z_axis = direction / norm(direction);

% 选择临时X轴(通常取[1,0,0]，如果与Z轴接近则换[0,1,0])
temp_x = [1; 0; 0];
if abs(dot(temp_x, z_axis)) > 0.9
    temp_x = [0; 1; 0];
end

% 计算Y轴(与Z和临时X轴垂直)
y_axis = cross(z_axis, temp_x);
y_axis = y_axis / norm(y_axis);

% 计算真正的X轴
x_axis = cross(y_axis, z_axis);

% 构建4×4齐次变换矩阵
T = eye(4);
T(1:3, 1) = x_axis;
T(1:3, 2) = y_axis;
T(1:3, 3) = z_axis;
T(1:3, 4) = point;

disp('4×4变换矩阵:');
disp(T);

k0= num2str(dot(x_axis, y_axis));
k1=num2str(dot(y_axis, z_axis));
k3=num2str(dot(z_axis, x_axis));
% 验证正交性
disp('X·Y: ' + num2str(dot(x_axis, y_axis)));
disp('Y·Z: ' + num2str(dot(y_axis, z_axis)));
disp('Z·X: ' + num2str(dot(z_axis, x_axis)));