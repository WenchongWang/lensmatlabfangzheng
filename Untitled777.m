

close all
clear
clc
plot3(0,0,0,'b*')


% R=rotx(30);
r100=[1 0 0 0;
    0 1 0 0;
    0 0 1 0;
    0 0 0 1];%齐次矩阵r4，坐标是0,0,0，方向是x，y，z
hold on
trplot(r100,'color','r');
hold on





% R=rotx(30);
r0=[1 0 0 9.32;
    0 1 0 -5.90;
    0 0 1 -8;
    0 0 0 1];%齐次矩阵r4，坐标是0,0,0，方向是x，y，z
hold on
trplot(r0,'color','r');
hold on


j37=troty(90)*r0; %先平移-2，然后x旋转90度。
hold on
trplot(j37,'color','b');%显示


j3=r0*transl(0,0,0)*troty(90); %先平移-2，然后x旋转90度。
hold on
trplot(j3,'color','b');%显示

j4=j3*trotz(60)*transl(0,-5,0)*transl(0,-5,0);%把j3坐标系在旋转60度，就是joint的作用。最后在y轴平移-10.
trplot(j4,'color','y');

J1=trotx(90)*transl(0,0,-2)*r0;%先平移z -2，然后旋转x90度。
hold on
trplot(J1,'color','y');

J7=r0*   (transl(0,-5,0)*transl(0,-5,0)*trotz(60)*transl(0,0,-2)*trotx(90)) ;
trplot(J7,'color','b','length', 5);
% h1=roty(90); %先沿着y轴旋转90度
% h2=rotx(180);%在沿着x轴旋转180.

h1=troty(90); %先沿着y轴旋转90度
h2=trotx(180);%在沿着x轴旋转180.
h3=h2*h1;
h4=h1*h2;
h5=r0*h1*h2;
h6=h1*h2*r0;
R = [0         0    -1;
     0      -1.0000    0;
    -1         0    0];

trplot(R,'color','y','length', 10);% 显示r4矩阵，就是坐标系。
tranimate(R,'color','y');%动态显示t5
% 计算偏航角 (Yaw)
psi = atan2(R(2,1), R(1,1));

% 计算俯仰角 (Pitch)
theta = asin(-R(3,1));

% 计算滚转角 (Roll)
phi = atan2(R(3,2), R(3,3));

% 将结果从弧度转换为角度
psi_deg = rad2deg(psi);
theta_deg = rad2deg(theta);
phi_deg = rad2deg(phi);

% 显示结果
disp(['Yaw (Z): ', num2str(psi_deg), ' degrees']);
disp(['Pitch (Y): ', num2str(theta_deg), ' degrees']);
disp(['Roll (X): ', num2str(phi_deg), ' degrees']);