% 给定的点和方向向量
% 清除环境并读取数据
close all; clear; clc;
point = [34.298999530, -77.665046752, -0.505284104];
z_axis = [1, 0, 0];

% 归一化Z轴
z_axis = z_axis / norm(z_axis);

% 选择任意的X轴方向（这里选择世界坐标系的X轴作为参考）
x_axis = [1, 0, 0];
if abs(dot(z_axis, x_axis)) > 0.99
    x_axis = [0, 1, 0]; % 如果Z轴与X轴接近平行，则改用Y轴
end

% 计算Y轴（通过叉积）
y_axis = cross(z_axis, x_axis);
y_axis = y_axis / norm(y_axis);

% 计算X轴（再次叉积以确保正交）
x_axis = cross(y_axis, z_axis);
x_axis = x_axis / norm(x_axis);

% 构建旋转矩阵
R = [x_axis; y_axis; z_axis]';

% 构建4x4齐次变换矩阵（包含旋转和平移）
T = [R, point'; 0, 0, 0, 1];

disp('4x4变换矩阵（旋转+平移）:');
disp(T);