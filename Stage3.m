%% 3.3
P0 = 100;
r = 0.9;
t = 10;
P = P0 * exp(r*t)

%% 3.5
%a
heatPerLamps = 100;
countOfLamps = 20;
heatPerFurn = 500;
countOfFurn = 4;
heatOut = 3000;
heatTotal = heatPerLamps * countOfLamps + heatPerFurn * countOfFurn + heatOut
%b
heatPerAircon = 2000;
countOfAirCon = ceil(heatTotal / heatPerAircon)

%% 3.13
distance = 120;
thetaMax = 30+3;
thetaMin = 30-3;
heightMax = distance * sind(thetaMax)
heightMin = distance * sind(thetaMin)

%% 3.17
G = [68,83,61,70,75,82,57,5,76,85,62,71,96,78,76,68,72,75,83,93];
mea = mean(G)
med = median(G)
mod = mode(G)
stdDev = std(G)
%平均值应当最能代表整体水平，因为它的值由所有的元素参与运算得出，而中间值或众数则仅使用了一小部分数据。
G = sort(G)

%% 3.20
%a
dice1 = ceil(rand(1)*6)
%b
dice2 = ceil(rand(1)*6)
%c
dicePair = [dice1, dice2]

%% 3.21
%a
mu = 70;
sigma = 2;
t = 0:1:120;
temperature = mu + sigma * randn(size(t))
%b
figure;
plot(t, temperature);
xlabel('times/mins');
ylabel('temp/°F');
title('运输盒温度随时间变化');
grid on;
%c
maxTemp = max(temperature)
minTemp = min(temperature)

