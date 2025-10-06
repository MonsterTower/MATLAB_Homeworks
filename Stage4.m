%% 4.1
a=[15 3 22;
   3  8  5;
   14 3 82];
b=[1;5;6];
c=[12 18 5 2];
%a
d = a(:,3)
%b
e = [b d]
%c
f = [b ; d(:)]
%d
g = [c(1,1:3);a]
%e
h = [a(1,3),c(2),b(1)]

%% 4.5
b = 0:1:10; 
h = 2:1:6; 
[B, H] = meshgrid(b, h);
Area = 0.5 * B .* H

%% 4.6
g = 9.8;
rhoHg = 13560;
rhoH2O = 1000;
P = (0:10:100)*1000;
[PGrid, rhoGrid] = meshgrid(P, [rhoHg, rhoH2O]);
hGrid = PGrid ./ (rhoGrid * g)

%% 4.8
a=[15 3 22;
   3  8  5;
   14 3 82];
b=[1;5;6];
c=[12 18 5 2];
aZeros = zeros(size(a))
bZeros = zeros(size(b))
cZeros = zeros(size(c))

%% 4.10
largeMagic = magic(6)
miniMagic = largeMagic(1:3,1:3)
rowSum = sum(miniMagic, 2);
colSum = sum(miniMagic, 1); 
diagSum1 = sum(diag(miniMagic));
diagSum2 = sum(diag(flipud(miniMagic)));
allSums = [rowSum; colSum'; diagSum1; diagSum2];
if all(allSums == allSums(1))
    disp("是魔方阵");
else
    disp("不是魔方阵");
end