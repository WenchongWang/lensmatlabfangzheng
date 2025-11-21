% 定义平移矩阵函数

% 
function T = transl(x, y, z)
    T = [1 0 0 x;
         0 1 0 y;
         0 0 1 z;
         0 0 0 1];
end

% 定义绕 z 轴旋转矩阵函数
function T = trotz(theta)
    theta = deg2rad(theta);
    T = [cos(theta) -sin(theta) 0 0;
         sin(theta) cos(theta) 0 0;
         0 0 1 0;
         0 0 0 1];
end
%------------正运动学


function T = troty(theta)
% 绕Y轴旋转的齐次变换矩阵
% 输入：theta - 旋转角度（度）
% 输出：4x4齐次变换矩阵
    
    theta = deg2rad(theta);
    T = [ cos(theta)  0  sin(theta)  0;
               0      1       0      0;
         -sin(theta) 0  cos(theta)  0;
               0      0       0      1];
end


function T = trotx(theta)
% 绕X轴旋转的齐次变换矩阵
% 输入：theta - 旋转角度（度）
% 输出：4x4齐次变换矩阵
    
    theta = deg2rad(theta);  % 角度转弧度
    T = [1      0           0      0;
         0 cos(theta) -sin(theta)  0;
         0 sin(theta)  cos(theta)  0;
         0      0           0      1];
end





%-----------------------end



% 定义 r0 矩
r0 = eye(4);

% 计算 j7
    j7 = r0 * transl(42.378, 3.7134, 90) * transl(0, 0, 80);

% 定义已知的 j9 矩阵
rm1 = [1 0 0 187.72; 0 1 0 99.53; 0 0 1 165; 0 0 0 1];
j9_known = rm1;

% 定义误差函数
function error = error_func(params)
    a = params(1);
    b = params(2);
rm4 = [1 0 0 42.3780; 0 1 0 3.7134; 0 0 1 170; 0 0 0 1];
    % 计算 j8
    j8 = rm4 * trotz(a) * trotz(180) * transl(-75, 0, 5);
    
    % 计算 j20
    j20 = j8 * trotz(180) * transl(75, 0, -5);
    
    % 计算 j9 表达式
    j9_expr = j20 * trotz(b) * transl(75, 0, -5);
    rm1 = [1 0 0 137.67; 0 1 0 77.41; 0 0 1 165; 0 0 0 1];
j9_known = rm1;
    % 计算误差
    error = reshape(j9_expr - j9_known, 16, 1);
end

% 初始猜测值
initial_guess = [0, 0];

% 使用 fsolve 进行数值求解
options = optimoptions('fsolve', 'Display', 'iter');
solutions = fsolve(@error_func, initial_guess, options);

% 提取解
a_sol = solutions(1);
b_sol = solutions(2);

% 打印结果
fprintf('a = %.4f 度, b = %.4f 度\n',mod((a_sol),360),mod( (b_sol),360));
    