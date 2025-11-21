% 输入数据（4个点，每行：x y z dx dy dz）

close all
clear
clc
data = [
    34.298999530, -77.665046752, -0.505284104, 0,0, 1;
    34.401016484, -77.549180252, -0.524661458, 1, 0, 0;
    34.500282805, -77.431058024, -0.544599885,0, 1, 0;
    34.596801671, -77.310814812, -0.565060025, -0.392133933, 0.144583014, -0.908474948
];

data11 = [
    34.298999530, -77.665046752, -0.505284104, -0.363507580, 0.166776346, -0.916541265;
    34.401016484, -77.549180252, -0.524661458, -0.373178087, 0.159333126, -0.913975421;
    34.500282805, -77.431058024, -0.544599885, -0.382627986, 0.152070650, -0.911301455;
    34.596801671, -77.310814812, -0.565060025, -0.392133933, 0.144583014, -0.908474948
];

% 初始化4个4×4矩阵的数组
matrices = zeros(4, 4, 4);








function error = error_func(params,i)

x=params(1);
y=params(2);
m1=params(3);
m2=params(4);

r0=[1 0 0 0;0 1 0 0;0 0 1 0;0 0 0 1];%齐次矩阵r4，坐标是0,0,0，方向是x，y，z

j3=r0*transl(0,0,0)* transl(0,y,0)*transl(0,0,9)* transl(x,0,0); %先平移-2，然后x旋转90度。
  j9_expr=j3*transl(-2,0,23)*trotx(m1)*transl(0,0,-16)*trotz(m2)*transl(0,0,25);%把j3坐标系在旋转60度，就是joint的作用。最后在y轴平移-10.


% rm1 = [
%      0.999986789  0.01601740        -0.00273407        32.2980;
%     -0.01598647   0.93955663       -0.34202014          -77.66 ;
%     -0.00290946   0.34201870        0.93968864          40.4950;
%     0.0000              0.0000          0.0000         1.0000
% ];

    % rm1 = [0.939 0.336 0.059 0.0000 ; -0.3420 0.925 0.1631 0.0000 ; 0.00 -0.1736 0.9848 0.00 ; 8.0000 22.7783 16.2430 1.0000 ];
    j9_known =   matrices(:, :, i) ;
    % 计算误差
    error = reshape(j9_expr - j9_known, 16, 1);
end






% 对每个点进行转换
for i = 1:size(data, 1)
    % 提取位置和方向
    translation = data(i, 1:3)';  % 平移向量
    z_axis = data(i, 4:6)';      % Z轴方向
    
    % 标准化Z轴
    z_axis = z_axis / norm(z_axis);
    
    % 选择临时向量（X轴）
    temp = [1, 0, 0]';
    
    % 如果Z轴几乎与临时向量平行，则选择Y轴
    if abs(dot(z_axis, temp)) > 0.9
        temp = [0, 1, 0]';
    end
    
    % 计算X轴
    x_axis = cross(temp, z_axis);
    x_axis = x_axis / norm(x_axis);
    
    % 计算Y轴（确保右手系）
    y_axis = cross(z_axis, x_axis);
    
    % 构建旋转矩阵
    rotation_matrix = [x_axis, y_axis, z_axis];
    
    % 构建4×4齐次变换矩阵
    homogeneous_matrix = eye(4);
    homogeneous_matrix(1:3, 1:3) = rotation_matrix;
    homogeneous_matrix(1:3, 4) = translation;



    
    % 保存到结果数组
    matrices(:, :, i) = homogeneous_matrix;









% 初始猜测值
initial_guess = [0, 0,pi/20, pi/30];

% 使用 fsolve 进行数值求解
options = optimoptions('fsolve', 'Display', 'iter');
solutions = fsolve(@error_func, initial_guess, options);

% 提取解
a_sol = solutions(1);
b_sol = solutions(2);
c_sol = solutions(3);
d_sol = solutions(4);

% 打印结果
fprintf('a = %.4f 度, b = %.4f 度\n',mod((a_sol),360),mod( (b_sol),360));













    
    % 输出结果（保留6位小数）
    fprintf('第%d个点的4×4齐次变换矩阵：\n', i);
    fprintf('%.6f\t%.6f\t%.6f\t%.6f\n', matrices(:, :, i)');
    fprintf('\n');
end


