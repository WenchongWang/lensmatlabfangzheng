 % 点的齐次坐标表示（x, y, z, 1）
point_homogeneous = [-4.2862, -0.5466, 42, 1];

% 法向量的齐次坐标表示（nx, ny, nz, 0）
normal_homogeneous = [0, 0, 1, 0];

% 创建点的位置矩阵（4x4）- 表示从原点到该点的平移
point_matrix = eye(4);
point_matrix(1:3, 4) = point_homogeneous(1:3)';

% 法向量不需要位置信息，仅表示方向（4x4矩阵形式）
normal_matrix = eye(4);
normal_matrix(1:3, 1:3) = diag(normal_homogeneous(1:3));  % 法向量方向矩阵

% 显示结果
disp('点的位置矩阵（4x4齐次矩阵）:');
disp(point_matrix);
disp(' ');
disp('点的齐次坐标:');
disp(point_homogeneous);
disp(' ');
disp('法向量的方向矩阵（4x4）:');
disp(normal_matrix);
disp(' ');
disp('法向量的齐次坐标:');
disp(normal_homogeneous);