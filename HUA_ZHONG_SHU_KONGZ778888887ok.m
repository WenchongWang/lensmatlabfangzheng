close all
clear
clc


function T = trotz(theta)
    % theta = deg2rad(theta);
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
    
    % theta = deg2rad(theta);
    T = [ cos(theta)  0  sin(theta)  0;
               0      1       0      0;
         -sin(theta) 0  cos(theta)  0;
               0      0       0      1];
end


function T = trotx(theta)
% 绕X轴旋转的齐次变换矩阵
% 输入：theta - 旋转角度（度）
% 输出：4x4齐次变换矩阵
    
    % theta = deg2rad(theta);  % 角度转弧度
    T = [1      0           0      0;
         0 cos(theta) -sin(theta)  0;
         0 sin(theta)  cos(theta)  0;
         0      0           0      1];
end



syms x1
syms y1
syms a1
syms c1

syms x y
j000888=sin(x)*sin(y);

plot3(1,2,3,'b*')
% R=rotx(30);
r0=[1 0 0 0;0 1 0 0;0 0 1 0;0 0 0 1];%齐次矩阵r4，坐标是0,0,0，方向是x，y，z
% hold on
% trplot(r0,'color','r');
hold on
%---定义参数
% x=10;
% y=20;
% z=0;
% m1=10;
% m2=20;


x=x1;
y=y1;
z=0;
m1=a1;
m2=c1;

%-----end
% 
% j3=r0*transl(0,0,0)* transl(0,y,0)*transl(0,0,0)* transl(x,0,0)*transl(0,0,z); %先平移-2，然后x旋转90度。
% hold on
% trplot(j3,'color','b');%显示
% %玻璃中心点位置坐标4*4矩阵
% j4=j3*transl(0,0,0)*troty(m1)*transl(0,0,0)*trotz(m2)*transl(0,0,178);%把j3坐标系在旋转60度，就是joint的作用。最后在y轴平移-10.
% trplot(j4,'color','y');

rbn1=[ 0 ;
     0 ;
     1 ;
     0 ];%齐次矩阵r4，坐标是0,0,0，方向是x，y，z
k9899=trotx(a1)*trotz(c1);
  looo2=      k9899*rbn1;
k9897=trotz(c1)*trotx(a1);
looo1=k9897*rbn1;

j3=r0*transl(0,0,0)* transl(0,y,0)*transl(0,0,0)* transl(x,0,0)*transl(0,0,z); %先平移-2，然后x旋转90度。
% hold on
% trplot(j3,'color','b');%显示
% %玻璃中心点位置坐标4*4矩阵
j4=j3*transl(0,0,0)*troty(m1)*transl(0,0,0)*trotz(m2)*transl(0,0,178);%把j3坐标系在旋转60度，就是joint的作用。最后在y轴平移-10.
% trplot(j4,'color','y');

%冲表达式的角度，分析了数据的特性。2025年6月18日16:08:25