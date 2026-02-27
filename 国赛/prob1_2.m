%第一问第一小问信度为90%，故令一二类错误率均为10%
clc;
clear;
x1=0.08+linspace(0,0.0199,1000);
x2=0.1001+linspace(0,0.0199,1000);
for i=1:1000
y(i)=TIME1(x1(i));
y(1000+i)=TIME1(x2(i));
end
plot([x1,x2],y);
function time=TIME1(p1)
p0 = 0.10;% 标称次品率
a = 0.10;% 第一类错误率
b = 0.10;% 第二类错误率
A = (1 - b) / a;
B = b / (1 - a);
logA = log(A);
logB = log(B);
n = 0;% 样本数
x = 0;% 次品数
LLR = 0;% 初始对数似然比
while LLR >= logB && LLR <= logA
    n = n + 1; 
    sample = rand() < p1; % 假设实际次品率为 p1
    x = x + sample;  % 更新次品数
    LLR = LLR -log((p1^sample * (1 - p1)^(n - sample)) / (p0^sample * (1 - p0)^(n - sample)));
    fprintf('样本数: %d, 次品数: %d, LLR: %.3f\n', n, x, LLR);
    if LLR > logA
        disp('拒绝原假设：次品率显著高于标称值，拒收该批零配件');
        break;
    elseif LLR < logB
        disp('接受原假设：次品率不显著高于标称值，接受该批零配件');
        break;
    end
end
time=n;
end

