% 清除环境并读取数据
clear;
a=-2;
b=0;
c=41;
% 输入数据（4个点，每行：x y z dx dy dz）
data12 = [
    10+a, -77.665046752+b, -0.505284104+c, -0.363507580, 0.166776346, -0.916541265;
    24.401016484+a, -77.549180252+b, -0.524661458+c, -0.6, 0.159333126, -0.913975421;
    14.500282805+a, -77.431058024+b, -0.544599885+c, -0.8, 0.152070650, -0.911301455;
    4.596801671+a, -77.310814812+b, -0.565060025+c, -0.5, 0.144583014, -0.908474948
];


data = [
    34.298999530+a, -77.665046752+b, -0.505284104+c, 0, 0, -0.916541265;
    34.401016484+a, -77.549180252+b, -0.524661458+c, -0.373178087, 0.159333126, -0.913975421;
    34.500282805+a, -77.431058024+b, -0.544599885+c, -0.382627986, 0.152070650, -0.911301455;
    34.596801671+a, -77.310814812+b, -0.565060025+c, -0.392133933, 0.144583014, -0.908474948
];

% 将位置和方向转换为齐次变换矩阵
matrices = positionDirectionToHomogeneous(data);

% 为每个点求解运动学参数
all_solutions = zeros(size(data, 1), 4);

for i = 1:size(data, 1)
    % 初始猜测值（调整为更合理的范围）
    initial_guess = [0, 0, 10, 0];
    
    % 使用 fsolve 进行数值求解（添加约束和优化选项）
    options = optimoptions('fsolve', ...
        'Display', 'iter', ...
        'FunctionTolerance', 1e-10, ...
        'OptimalityTolerance', 1e-10, ...
        'StepTolerance', 1e-10, ...
        'MaxIterations', 500);
    
    options11 = optimoptions('fsolve', 'Display', 'iter');
    % 匿名函数传递当前点的矩阵
    error_function = @(params) error_func(params, i, matrices);
    
    % 求解
    solutions = fsolve(error_function, initial_guess, options);
    
    % 保存结果
    all_solutions(i, :) = solutions;
    
    % 转换为角度并打印结果
    a_deg = (solutions(1));
    b_deg = (solutions(2));
    m1_deg = (solutions(3));
    m2_deg = (solutions(4));
    
    fprintf('第%d个点的求解结果:\n', i);
    fprintf('  a = %.6f mm, b = %.6f mm, m1 = %.6f 度, m2 = %.6f 度\n', ...
        a_deg, b_deg, m1_deg, m2_deg);
    
    % % 验证解的误差
    j9_calculated = forwardKinematics(solutions, i, matrices);
    error = norm(reshape(j9_calculated - matrices(:, :, i), 16, 1));
    fprintf('  解的误差: %.10f\n\n', error);
%

% 计算差值矩阵
diff_matrix = abs(j9_calculated - matrices(:,:,i));

% 创建图形
figure('Position', [100, 100, 800, 600]);

% 绘制热图
subplot(2,1,1);
imagesc(diff_matrix);
colorbar;
title('矩阵差异热图');
xlabel('列'); ylabel('行');

% 添加具体数值标签
for row = 1:4
    for col = 1:4
        text(col, row, sprintf('%.4f', diff_matrix(row,col)));
    end
end
% 绘制误差分解条形图
subplot(2,1,2);
bar(diff_matrix(:), 'grouped');
title('每个元素的绝对误差');
xlabel('元素线性索引'); ylabel('误差值');
xticks(1:16);
% xticklabels(arrayfun(@(n)sprintf('(%d,%d)', ceil(n/4), mod(n-1,4)+1), 1:16));
grid on;

% 显示总误差
sgtitle(sprintf('矩阵差异分析（总误差范数: %.4f）', norm(diff_matrix(:))));

% 计算旋转和平移分量的单独误差
rotation_error = norm(diff_matrix(1:3,1:3), 'fro');
translation_error = norm(diff_matrix(1:3,4));
disp(['旋转误差: ', num2str(rotation_error)]);
disp(['平移误差: ', num2str(translation_error)]);






% % 显示差值矩阵
%  imagesc(abs(j9_calculated - matrices(:,:,i)));
%  colorbar;
%  title('矩阵差异绝对值');
%  xlabel('列'); ylabel('行');

end

% 函数：将位置和方向转换为齐次变换矩阵
function matrices = positionDirectionToHomogeneous(data)
    n_points = size(data, 1);
    matrices = zeros(4, 4, n_points);
    
    for i = 1:n_points
        % 提取位置和方向
        translation = data(i, 1:3)';  % 平移向量
        z_axis1 = data(i, 4:6)';      % Z轴方向
        
        % 标准化Z轴
        z_axis1 = (z_axis1 / norm(z_axis1))*(-1);
        
        % 选择临时向量（X轴）
        x_axis1 = [1, 0, 0]';
        
        % 如果Z轴几乎与临时向量平行，则选择Y轴
        if abs(dot(z_axis1, x_axis1)) > 0.9
            x_axis1 = [0, 1, 0]';
        end
        

y_axis1 = cross(z_axis1, x_axis1);
y_axis1 = (y_axis1 / norm(y_axis1));

% 计算X轴（再次叉积以确保正交）
x_axis1 = cross(y_axis1, z_axis1);
x_axis1 = (x_axis1 / norm(x_axis1));




        % % 计算X轴和Y轴
        % x_axis = cross(temp, z_axis);
        % x_axis = x_axis / norm(x_axis);
        % y_axis = cross(z_axis, x_axis);
        
        % 构建旋转矩阵
        rotation_matrix = [x_axis1, y_axis1, z_axis1];
        
        % 构建4×4齐次变换矩阵
        homogeneous_matrix = eye(4);
        homogeneous_matrix(1:3, 1:3) = rotation_matrix;
        homogeneous_matrix(1:3, 4) = translation;
        
        % 保存结果
        matrices(:, :, i) = homogeneous_matrix;
    end
end

% 函数：计算正运动学
function j9_expr = forwardKinematics(params, i, matrices)
    % 提取参数
    x = params(1);
    y = params(2);
    m1 = params(3);  % X轴旋转角度（弧度）
    m2 = params(4);  % Z轴旋转角度（弧度）

    % 基础坐标系
    r0 = eye(4);

    % 变换序列
    j3 = r0 * transl(0, 0, 0) * transl(0, y, 0) * transl(0, 0, 9) * transl(x, 0, 0);
    j9_expr = j3 * transl(-2, 0, 23) * trotx(m1) * transl(0, 0, -16) * trotz(m2) * transl(0, 0, 25);
end

% 函数：计算误差
function error = error_func(params, i, matrices)

   x = params(1);
    y = params(2);
    m1 = params(3);  % X轴旋转角度（弧度）
    m2 = params(4);  % Z轴旋转角度（弧度）
    
    % 基础坐标系
    r0 = eye(4);
    
    % 变换序列
    j3 = r0 * transl(0, 0, 0) * transl(0, y, 0) * transl(0, 0, 9) * transl(x, 0, 0);
    j9_expr11 = j3 * transl(-2, 0, 23) * trotx(m1) * transl(0, 0, -16) * trotz(m2) * transl(0, 0, 25);

    % 计算当前参数下的变换矩阵
    j9_expr = j9_expr11;
    
    % 获取目标矩阵
    j9_known = matrices(:, :, i);
    
    % 计算误差（矩阵元素的差值）
    error = reshape(j9_expr - j9_known, 16, 1);
end