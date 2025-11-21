% 点坐标（平移向量）
translation = [34.298999530, -77.665046752, -0.505284104];

% 方向向量（Z轴方向）
z_axis = [-0.363507580, 0.166776346, -0.916541265];

% 1. 标准化Z轴
z_axis = z_axis / norm(z_axis);

% 2. 选择一个不与Z轴平行的临时向量（这里选择X轴）
temp = [1, 0, 0];

% 3. 如果Z轴几乎与临时向量平行，则选择Y轴作为临时向量
if abs(dot(z_axis, temp)) > 0.9
    temp = [0, 1, 0];
end

% 4. 计算X轴（临时向量与Z轴的叉乘）
x_axis = cross(temp, z_axis);
x_axis = x_axis / norm(x_axis);

% 5. 计算Y轴（Z轴与X轴的叉乘，确保右手系）
y_axis = cross(z_axis, x_axis);

% 6. 构建旋转矩阵（注意MATLAB是按列存储）
rotation_matrix = [x_axis', y_axis', z_axis'];

% 7. 构建4×4齐次变换矩阵
homogeneous_matrix = eye(4);
homogeneous_matrix(1:3, 1:3) = rotation_matrix;
homogeneous_matrix(1:3, 4) = translation';

% 输出结果（保留6位小数）
fprintf('4×4齐次变换矩阵：\n');
fprintf('%.6f\t%.6f\t%.6f\t%.6f\n', homogeneous_matrix');