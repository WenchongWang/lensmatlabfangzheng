% 给定的4×4变换矩阵
clear;
T = [0.931591240502880, 0, -0.363507579863618, 32.2980000000000;
     0.0650762515301093, -0.983844871878971, 0.166776345937428, -77.6600000000000;
     -0.357635068337956, -0.179023093698692, -0.916541264656128, 40.4950000000000;
     0, 0, 0, 1];

% 1. 提取位置
position = T(1:3, 4)';

% 2. 提取旋转矩阵
R = T(1:3, 1:3);

% 3. 将旋转矩阵转换为ZYX欧拉角(弧度)
% 注意MATLAB的atan2参数顺序是(y,x)
sy = sqrt(R(1,1)^2 + R(2,1)^2);
singular = sy < 1e-6; % 检查万向节锁

if ~singular
    x = atan2(R(3,2), R(3,3));
    y = atan2(-R(3,1), sy);
    z = atan2(R(2,1), R(1,1));
else
    x = atan2(-R(2,3), R(2,2));
    y = atan2(-R(3,1), sy);
    z = 0;
end

euler_angles_rad = [x, y, z]; % [roll, pitch, yaw] 弧度
euler_angles_deg = rad2deg(euler_angles_rad); % 转换为角度

% 显示结果
disp('位置(X,Y,Z):');
disp(position);
disp('欧拉角(roll,pitch,yaw 弧度):');
disp(euler_angles_rad);
disp('欧拉角(roll,pitch,yaw 度):');
disp(euler_angles_deg);

% 验证旋转矩阵是否正交
disp('旋转矩阵正交性检查(R*R^T):');
disp(R * R');