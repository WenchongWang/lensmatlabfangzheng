% 定义平移变换函数
function T = transl(dx, dy, dz)
    T = eye(4);
    T(1:3, 4) = [dx; dy; dz];
end

% 定义绕x轴旋转变换函数
function T = trotx(theta)
    T = eye(4);
    T(2,2) = cos(theta);
    T(2,3) = -sin(theta);
    T(3,2) = sin(theta);
    T(3,3) = cos(theta);
end

% 定义变量
x = 1;    % 示例值，可根据需要修改
y = 2;    % 示例值，可根据需要修改
m1 = pi/4; % 示例旋转角度，可根据需要修改



%目标点

p1={0,	0 ,	0,	-4.28620000000000;
   0,	0	,0	,-0.546600000000000;
   0,	0,	1	,42;
   0,	0	,0	,1};

%已知点
p0={0,	0 ,	0,	0;
   0,	0	,0	,0;
   0,	0,	1	,0;
   0,	0	,0	,1};




% 计算原始变换矩阵
T_original = transl(0, y, 0) * transl(0, 0, 9) * transl(x, 0, 0) * ...
             transl(-2, 0, 23) * trotx(m1) * transl(0, 0, 0);

% 计算逆变换矩阵（按相反顺序求逆）
T_inverse = transl(0, 0, 0) * trotx(-m1) * transl(2, 0, -23) * ...
transl(-x, 0, 0) * transl(0, 0, -9) * transl(0, -y, 0)* transl(0, -10, 55) * transl(0, 0, z);


% 验证：原始矩阵乘以逆矩阵应接近单位矩阵
T_verify = T_original * T_inverse;

% 显示结果
disp('原始变换矩阵:');
disp(T_original);
disp(' ');
disp('逆变换矩阵:');
disp(T_inverse);
disp(' ');
disp('验证 (原始矩阵 * 逆矩阵):');
disp(T_verify);
