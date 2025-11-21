% 定义平移矩阵函数
% rm1 这个地方怎么样都搞不对，不知道问题出在哪里？

close all
clear
clc
% 定义 r0 矩
r2 = eye(4);
r0=[1 0 0 0;0 1 0 0;0 0 1 0;0 0 0 1];%齐次矩阵r4，坐标是0,0,0，方向是x，y，z
% rm10 = [
%      0.999986789  0.01601740        -0.00273407        32.2980;
%     -0.01598647   0.93955663       -0.34202014          -77.66 ;
%     -0.00290946   0.34201870        0.93968864          40.4950;
%     0.0000              0.0000          0.0000         1.0000
% ];
% 
% rm1 = [0.931591240502880, 0, -0.363507579863618, 32.2980000000000;
%      0.0650762515301093, -0.983844871878971, 0.166776345937428, -77.6600000000000;
%      -0.357635068337956, -0.179023093698692, -0.916541264656128, 40.4950000000000;
%      0, 0, 0, 1];


% 定义误差函数
function error = error_func(params)

x=params(1);
y=params(2);
m1=params(3);
m2=params(4);

r0=[1 0 0 0;0 1 0 0;0 0 1 0;0 0 0 1];%齐次矩阵r4，坐标是0,0,0，方向是x，y，z

j3=r0*transl(0,0,0)* transl(0,y,0)*transl(0,0,9)* transl(x,0,0); %先平移-2，然后x旋转90度。
  j9_expr=j3*transl(-2,0,23)*trotx(m1)*transl(0,0,-16)*trotz(m2)*transl(0,0,25);%把j3坐标系在旋转60度，就是joint的作用。最后在y轴平移-10.


rm10 = [
     0.999986789  0.01601740        -0.00273407        32.2980;
    -0.01598647   0.93955663       -0.34202014          -77.66 ;
    -0.00290946   0.34201870        0.93968864          40.4950;
    0.0000              0.0000          0.0000         1.0000
];

rm1 = [0.207, -0.978, 0 -22.0;
     0.5327, 0.1132, 0.838, 2.548;
     -0.8203, -0.1743, 0.544, 36.901;
     0, 0, 0, 1];


    % rm1 = [0.939 0.336 0.059 0.0000 ; -0.3420 0.925 0.1631 0.0000 ; 0.00 -0.1736 0.9848 0.00 ; 8.0000 22.7783 16.2430 1.0000 ];
    j9_known = rm1;
    % 计算误差
    error = reshape(j9_expr - j9_known, 16, 1);
end

% 初始猜测值
initial_guess = [0, 0,0, 0];

% 使用 fsolve 进行数值求解
% options = optimoptions('fsolve', 'Display', 'iter');
options11 = optimoptions('fsolve', ...
        'Display', 'iter', ...
        'FunctionTolerance', 1e-10, ...
        'OptimalityTolerance', 1e-10, ...
        'StepTolerance', 1e-10, ...
        'MaxIterations', 500);

options = optimoptions('fsolve', ...
    'Display', 'iter', ...
    'Algorithm', 'trust-region-dogleg', ... % 或尝试 'levenberg-marquardt'
    'MaxIterations', 1000, ...
    'MaxFunctionEvaluations', 5000, ...
    'FunctionTolerance', 1e-10, ...
    'StepTolerance', 1e-10, ...
    'OptimalityTolerance', 1e-8);

solutions = fsolve(@error_func, initial_guess, options);

% 提取解
a_sol = solutions(1);
b_sol = solutions(2);
c_sol = solutions(3);
d_sol = solutions(4);

% 打印结果
fprintf('a = %.4f 度, b = %.4f 度\n',mod((a_sol),360),mod( (b_sol),360));
    