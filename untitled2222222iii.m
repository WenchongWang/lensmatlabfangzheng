% % 数值验证示例
x_val = 1; y_val = 2; m1_val = pi/4; m2_val = pi/6;

% 计算变换矩阵
J_num = transl(x_val,y_val,0) * troty(m1_val) * trotz(m2_val) * transl(0,0,178);

% 计算逆矩阵
J_inv_num = transl(0,0,-178) * trotz(-m2_val) * troty(-m1_val) * transl(-x_val,-y_val,0);

% 验证 J * J_inv = I
I = J_num * J_inv_num;
disp('验证结果 (应为单位矩阵):');
disp(I);