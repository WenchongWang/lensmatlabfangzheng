

close all
clear
clc
plot3(1,2,3,'b*')
% R=rotx(30);
r0=[1 0 0 0;0 1 0 0;0 0 1 0;0 0 0 1];%齐次矩阵r4，坐标是0,0,0，方向是x，y，z
hold on
trplot(r0,'color','r');
hold on
%---定义参数
x=10;
y=20;
m1=10;
m2=20;
%-----end

j3=r0*transl(0,0,0)* transl(0,y,0)*transl(0,0,9)* transl(x,0,0); %先平移-2，然后x旋转90度。
hold on
trplot(j3,'color','b');%显示
j4=j3*transl(-2,0,23)*trotx(m1)*transl(0,0,-16)*trotz(m2);%把j3坐标系在旋转60度，就是joint的作用。最后在y轴平移-10.
trplot(j4,'color','y');

