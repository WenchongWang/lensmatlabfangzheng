% 定义平移矩阵函数

close all
clear
clc
% 定义 r0 矩
r2 = eye(4);%单位矩阵
 r0=[1 0 0 0;0 1 0 0;0 0 1 0;0 0 0 1];%齐次矩阵r4，坐标是0,0,0，方向是x，y，z
lo0=r0*(transl(0,0,-178))^-1;  %验证旋转矩阵结果是不是 0 0 178 ，验证ok。

lo1=r0*(transl(0,0,178));
lo2=(transl(0,0,178))*r0;

%-----------------------------
A = [1 2; 3 4];
A_inv = A^-1;
mk0=A*A_inv;

% rm1=  [ 0.9278         0    0.3732   34.4010;
%     0.0641    0.9851   -0.1593  -77.5492;
%    -0.3676    0.1717    0.9140  177.4753;
%          0         0         0    1.0000];


% 定义误差函数
function error = error_func(params)

x=params(1);
y=params(2);
m1=params(3);
m2=params(4);
z=params(5);

% z=0;

rm1=  [ 0.9278         0    0.3732   34.4010;
    0.0641    0.9851   -0.1593  -77.5492;
   -0.3676    0.1717    0.9140  177.4753+z;
         0         0         0    1.0000];

  % j9_expr=rm1*transl(0,0,-178)*trotz(-m2)*troty(-m1)*transl(-x,0,0)*transl(0,-y,0)*transl(0,0,178);

% 
% k20=transl(-34.4010,77.5492,-177.4753)*rm1;
% 
% k21=trotz(-d_sol)*k20;
% k22=troty(-c_sol)*k21;

u01=rm1*(transl(0,0,178)^-1);
u02=u01* ((trotz(m2))^-1);
u03=u02*(troty(m1))^-1;
u04=u03*(transl(0,y,0))^-1;
u05=u04*(transl(x,0,0))^-1;

% 存在一个问题就是不要调试，无法及时发现潜在的代码过程是否有问题
 j9_expr=transl(0,0,178)*u05;


  % j9_expr=rm1*transl(0,0,-178)*trotz(-m2)*troty(-m1)*transl(-x,0,0)*transl(0,-y,0)*transl(0,0,178);

    % rm1 = [0.939 0.336 0.059 0.0000 ; -0.3420 0.925 0.1631 0.0000 ; 0.00 -0.1736 0.9848 0.00 ; 8.0000 22.7783 16.2430 1.0000 ];
    % j9_known = rm1;
    r0=[1 0 0 0;
        0 1 0 0;
        0 0 1 178;
        0 0 0 1];%齐次矩阵r4，坐标是0,0,0，方向是x，y，z
    % 计算误差
    error = reshape(j9_expr - r0, 16, 1);
end

% 初始猜测值
initial_guess = [0, 0,0,0, 0];

% 使用 fsolve 进行数值求解
options = optimoptions('fsolve', 'Display', 'iter');
solutions = fsolve(@error_func, initial_guess, options);

% 提取解
a_sol_x = solutions(1);
 b_sol_y= solutions(2);
c_sol_m1_b = solutions(3);
d_sol_m2_c = solutions(4);
z_sol=solutions(5);


rm1=  [ 0.9278         0    0.3732   34.4010;
    0.0641    0.9851   -0.1593  -77.5492;
   -0.3676    0.1717    0.9140  177.4753+z_sol;
         0         0         0    1.0000];
er000188=transl(0,0,178)*(rm1*transl(0,0,178)^-1*(trotz(d_sol_m2_c))^-1*(troty(c_sol_m1_b))^-1*(transl(0, b_sol_y,0))^-1*(transl(a_sol_x,0,0))^-1);


er0001=rm1*(transl(0, b_sol_y,0))^-1*(transl(a_sol_x,0,0))^-1*(trotz(d_sol_m2_c))^-1*(troty(c_sol_m1_b))^-1;



%-------------------

r0=[1 0 0 0;0 1 0 0;0 0 1 0;0 0 0 1];%齐次矩阵r4，坐标是0,0,0，方向是x，y，z

j3=r0*transl(0,0,0)* transl(0,b_sol_y,0)*transl(0,0,0)* transl(a_sol_x,0,0); %先平移-2，然后x旋转90度。
  j9_expryyy=j3*transl(0,0,0)*troty(c_sol_m1_b)*transl(0,0,0)*trotz(d_sol_m2_c)*transl(0,0,178)*transl(0,0,0);%

% 为什么带回来以后，结果有和目标值解答出来的不一样了。2025年6月12日14:57:54


%--------------








r0=[1 0 0 0;0 1 0 0;0 0 1 0;0 0 0 1];%齐次矩阵r4，坐标是0,0,0，方向是x，y，z
o1=troty(-c_sol_m1_b)*rm1;% 每个移动然后对照实际的看哪里的问题。2025年6月12日08:17:37

F_COR1=r0*troty(-c_sol_m1_b);% 看下这个坐标系位置
o2880=trotz(-45)*o1;%o1是点，参考坐标系是多少了？
o288=trotz(-90)*F_COR1*o1;%o1是点，参考坐标系是多少了？
o29=o1*trotz(-d_sol_m2_c);
o2=trotz(-d_sol_m2_c)*o1;% 就是这里没有对上了。2025年6月12日08:25:09
o3=transl(-a_sol_x,0,0)*o2;
o4=transl(0,- b_sol_y,0)*o3;

error200=transl(0,- b_sol_y,0)*transl(-a_sol_x,0,0)*trotz(-d_sol_m2_c)*troty(-c_sol_m1_b)*rm1;



%---------------验证误差



rm1=  [ 0.9278         0    0.3732   34.4010;
    0.0641    0.9851   -0.1593  -77.5492;
   -0.3676    0.1717    0.9140  177.4753;
         0         0         0    1.0000];



rm11=  [ 0.9278         0    0.3732   34.4010;
    0.0641    0.9851   -0.1593  -77.5492;
   -0.3676    0.1717    0.9140  177.4753;
         0         0         0    1.0000];




k20=transl(-34.4010,77.5492,-177.4753)*rm11;

k21=trotz(-d_sol_m2_c)*k20;
k22=troty(-c_sol_m1_b)*k21;








k1=transl(0,0,-178)*rm11;% k1=rm11*transl(0,0,-178),这个表示的意思是是以当前方向为坐标系进行的平移操作。

k2=k1*trotz(-d_sol_m2_c);
k3=k2*troty(-c_sol_m1_b);
k4=k3*transl(-a_sol_x,0,0);
k5=k4*transl(0,-b_sol_y,0);
k6=k5*transl(0,0,178);



 j9_expr=rm1*transl(0,0,-178)*trotz(-d_sol_m2_c)*troty(-c_sol_m1_b)*transl(-a_sol_x,0,0)*transl(0,-b_sol_y,0)*transl(0,0,178);
  r0=[1 0 0 0;
      0 1 0 0;
      0 0 1 178;
      0 0 0 1];%齐次矩阵r4，坐标是0,0,0，方向是x，y，z
  erro1= r0-j9_expr;
% 打印结果
fprintf('a = %.4f 度, b = %.4f 度\n',mod((a_sol_x),360),mod( (b_sol_y),360));
    