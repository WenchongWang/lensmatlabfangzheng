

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
j4=j3*transl(-2,0,23)*trotx(m1)*transl(0,0,-16)*trotz(m2)*transl(0,0,25);%把j3坐标系在旋转60度，就是joint的作用。最后在y轴平移-10.
trplot(j4,'color','y');


rm1 = [
     1  0       0       4;
    0 1       0          5 ;
    0   0      1         6;
    0.0000     0.0000          0.0000         1.0000
];


% 旋转中心：(P(1, 2, 3)\)
% 目标点：\(Q(4, 5, 6)\)（齐次坐标：\((4, 5, 6, 1)\)）
% 旋转角度：\(\theta = 90^\circ\)（\(\cos\theta = 0\)，\(\sin\theta = 1\)）

m0=trotx(90)*transl(-1,-2,-3);
m1= transl(1,2,3)*m0;
m3=m1*rm1;
m4=transl(1,2,3)*trotx(90)*transl(-1,-2,-3)*rm1;% 按照网上提供的参数进行分析。


%--------跟新机器的程序



k_o=rm1*((transl(-1,-2,-3)*trotx(90))*transl(1,2,3));
trplot(k_o,'color','y');
