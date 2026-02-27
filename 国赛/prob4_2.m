clc;
clear;
[target, plan] = maximize_profit(0.1, 0.1, 0.1, 4, 18, 2, 3, 3,6, 56, 6,5);
%此处以情况一数据为例
plan=sum(plan,2)/1000;
function [target, plan] = maximize_profit(pd1, pd2, pdp, c1b, c2b, c1c, c2c, cpc,cm, sp, cl,cb)
%参数解释 pd1 零配件1的次品率  pd2 零配件2的次品率 pdp 成品的次品率 
% c1b 购买零配件1的成本 c2b 购买零配件2的成本 c1c 检测零配件1的成本
%c2c 检测零配件2的成本 cpc 检测成品的成本 sp 售价 cl 调换损失
% cb 拆解费用 cm 装配费用
% pd1=0.05;pd2=0.05;pdp=0.05;c1b=4;c2b=18;c1c=2;c2c=2;cpc=3;cm=6;sp=56;cl=10;cb=40;
t=0;    
plan=zeros(7,1000);%最佳决策
n=10000;%假设进货零件各10000件
n0=2000000;%样本数
t=t-n*c1b-n*c2b; %购买零件的成本

for i=1:1000
    flag=1;
    pd1=pd1+rand()*(pd1*(1-pd1)/n0)^(0.5)*1.96;%置信度95%是边界值为1.96
    pd2=pd2+rand()*(pd2*(1-pd2)/n0)^(0.5)*1.96;
    pdp=pdp+rand()*(pdp*(1-pdp)/n0)^(0.5)*1.96;
%阶段一 对于零件1和2是否进行检查
T1=zeros(4,1);
T1(1)=T1(1)-(pd1+pd2-pd1*pd2)*n*(cl+cm);
T1(2)=T1(2)-n*c2c-n*(cl+cm)*pd1;
T1(3)=T1(3)-n*c1c-n*(cl+cm)*pd2;
T1(4)=T1(4)-n*c2c-n*c1c;
[t1,ind]=max(T1);
t=t+t1;%t1为阶段一的最优利润
if ind==1
    plan(1,i)=0;
    plan(2,i)=0;
    s1=0;
    s2=1;
    pd3=pd1*pd2+(1-pd1)*pd2+(1-pd2)*pd1+(1-pd1)*(1-pd2)*pdp;
elseif ind ==2
     plan(1,i)=0;
     plan(2,i)=1;
     s1=0;
     s2=1;
     pd3=(1-pd1)*pdp+pd1;
elseif ind ==3
     plan(1,i)=1;
     plan(2,i)=0;
     s1=1;
     s2=0;
     pd3=(1-pd2)*pdp+pd2;
elseif ind ==4
     plan(1,i)=1;
     plan(2,i)=1; 
     s1=1;
     s2=1;
     pd3=pdp;
end
n1=n-max(n*s1*pd1,n*s2*pd2);

%阶段二 对成品是否进行检验
T2=zeros(2,1);
T2(1)=T2(1)-n1*pd3*cl;
T2(2)=T2(2)-n1*cpc;
[t2,ind]=max(T2);
if ind==1
    plan(3,i)=0;
elseif ind==2
    plan(3,i)=1;
end
n3=n1*pd3;
t=t+t2;


%阶段三 对于次品是拆还是丢弃
T3=zeros(2,1);
if s2==0
    if s1==0
        da=pd1/pd3;
        db=pd2/pd3;
    elseif s1==1
        da=0;
        db=pd2/pd3;
    end
elseif s2==1
    if s1==0
        da=pd1/pd3;
        db=0;
    elseif s1==1
        da=0;
        db=0;
    end
end
T3(1)=T3(1);
T3(2)=T3(2)-n3*((cb+cm)-(1-da)*(1-db)*(1-pdp)*sp);
[t3,ind]=max(T3);
if ind==1
     plan(4,i)=0;
     flag=0;
elseif ind==2
     plan(4,i)=1;
end
t=t+t3;


%阶段四 对于拆了以后是否再检查零部件1和2
T4=zeros(4,1);
T4(1)=T4(1)-(da+db-da*db)*n3*(cl+cm);
T4(2)=T4(2)-n3*c2c-n3*(cl+cm)*da;
T4(3)=T4(3)-n3*c1c-n3*(cl+cm)*db;
T4(4)=T4(4)-n3*c2c-n3*c1c;
[t4,ind]=max(T4);
t=t+t4;%t1为阶段一的最优利润
if flag==1
if ind==1
    plan(5,i)=0;
    plan(6,i)=0; 
    n4=n3;
    s5=0;s6=0;
elseif ind ==2
     plan(5,i)=0;
     plan(6,i)=1; 
     n4=n3-db*n3;
     s5=0;s6=1;
elseif ind ==3
     plan(5,i)=1;
     plan(6,i)=0; 
     n4=n3-da*n3;
     s5=1;s6=0;
elseif ind ==4
     plan(5,i)=1;
     plan(6,i)=1; 
     n4=n3-n3*max(da,db);
     s5=1;s6=1;
end 
elseif flag==0
    plan(5,i)=0;
    plan(6,i)=0; 
    s5=0;s6=0;
end

%阶段五 对于新组装的成品是否检测
T5=zeros(2,1);
if s1==1&&s2==1&&s5==0&&s6==0
    p3=pdp;
elseif s1==1&&s2==0&&s5==0&&s6==1
    p3=pdp;
 elseif s1==0&&s2==1&&s5==1&&s6==0
    p3=pdp;
 elseif s1==0&&s2==0&&s5==1&&s6==1
    p3=pdp;
 elseif s1==1&&s2==0&&s5==0&&s6==0
    p3=(1-db)*pdp+db;
 elseif s1==0&&s2==1&&s5==0&&s6==0
    p3=(1-da)*pdp+da;
 elseif s1==0&&s2==0&&s5==0&&s6==0
    p3=da*db+(1-da)*db+(1-db)*da+(1-da)*(1-db)*pdp;
end
 if flag==1
T5(1)=T5(1)-n4*p3*cl;
T5(2)=T5(2)-n1*cpc;
[t5,ind]=max(T5);
if ind==1
    plan(7,i)=0;
elseif ind==2
    plan(7,i)=1;
end
t=t+t5;
elseif flag==0
    plan(7,i)=0;
end
target=t/n;
end

end