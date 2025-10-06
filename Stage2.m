%% 2.5
%a
a = 5;
volume = a*a

%% 2.8
%a
r = 3;
h = [1,5,12];
area = pi * r * r .* h
%b
h = 12;
b = [2,4,6];
area = 0.5 * h .* b
%c
h = 6;
volume = h.*area

%% 2.13
G = 6.673e-11;
m1 = 6e24;
m2 = 7.4e22;
distance = 3.9e8;
gravity = G * m1 * m2 / (distance * distance)

%% 2.14
distance = linspace(3.8e8,4.0e8,10);
gravity = G * m1 * m2 ./ distance.^2;
format short g;
[distance',gravity']
format short;

%% 2.15
%a
P = linspace(0,400,10);
n = 2;
V = 1;
a = 5.536;
b = 0.03049;
R = 0.08314472;
T1 = V / n / R .* P;
T2 = (P + n*n*a/V/V)*(V - n*b)/n/R;
[T1',T2']
%b
P = 220;
V = linspace(0.1,10,10);
T1 = V / n / R .* P;
T2 = (P + n*n*a./V.^2).*(V - n*b)/n/R;
[T1',T2']

%% 2.18
% 姓名：郑锦泽 
% 日期：2025年10月4日  
% 选择题目：2.13 和 2.14 题为例
%
% 根据牛顿万有引力定律：
%
%     F = G * m1 * m2 / r^2
%
% 其中：
% G 为万有引力常数  
% m1、m2 分别为两个质点（这里是地球和月球）的质量  
% r 为它们之间的距离  
% 所以我们先分别赋值
G = 6.673e-11;
m1 = 6e24;
m2 = 7.4e22;
% 2.14要求r是一个范围，所以使用linspace函数
distance = linspace(3.8e8,4.0e8,10);
% 得到一个一维向量，后面计算的时候就要记得逐元素计算
gravity = G * m1 * m2 ./ distance.^2;
% 最后调整格式，分两列分别输出距离和该距离下的重力大小
format short g;
[distance',gravity']
format short;