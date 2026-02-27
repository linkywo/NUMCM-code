clc;
clear;
[target, plan] = maximize_profit(0.1,0.1,0.1,0.1,0.1,0.1,0.1,0.1,0.1,0.1,0.1,0.1,2,8,12,2,8,12,8,12,1,1,2,1,1,2,1,2,4,4,4,6,8,8,8,8,6,6,6,10,200,40 );
plan=sum(plan,2)/1000;
function [target, plan] = maximize_profit(pl1,pl2,pl3,pl4,pl5,pl6,pl7,pl8,pb1,pb2,pb3,ppd,lb1,lb2,lb3,lb4,lb5,lb6,lb7,lb8,lc1,lc2,lc3,lc4,lc5,lc6,lc7,lc8,bc1,bc2,bc3,pc,bm1,bm2,bm3,pm,bb1,bb2,bb3,pb,cp,cl)
%参数解释 pli 为零件1~8的次品率 pbi为半成品1~3的次品率 ppd为成品的次品率 
%lbi为零件1~8的购买成本 lci为零件1~8的检测成本 bci为半成品的检测成本
%pc为成品的检测成本 bmi为半成品的装配成本 pm为成品的装配成本
%bbi为半成品拆解的费用 pb为成品拆解的费用 cp为售价 cl为调换的费用
% pl1=0.1;pl2=0.1;pl3=0.1;pl4=0.1;pl5=0.1;pl6=0.1;pl7=0.1;pl8=0.1;pb1=0.1;pb2=0.1;pb3=0.1;ppd
t=0;    
plan=zeros(16,1000);%最佳决策
n0=500000;
n=10000;%假设进货零件各10000件

for i=1:1000
    pl1=pl1+rand()*(pl1*(1-pl1)/n0)^(0.5)*1.96;%置信度95%是边界值为1.96
    pl2=pl2+rand()*(pl2*(1-pl2)/n0)^(0.5)*1.96;
    pl3=pl3+rand()*(pl3*(1-pl3)/n0)^(0.5)*1.96;
    pl4=pl4+rand()*(pl4*(1-pl4)/n0)^(0.5)*1.96;
    pl5=pl5+rand()*(pl5*(1-pl5)/n0)^(0.5)*1.96;
    pl6=pl6+rand()*(pl6*(1-pl6)/n0)^(0.5)*1.96;
    pl7=pl7+rand()*(pl7*(1-pl7)/n0)^(0.5)*1.96;
    pl8=pl8+rand()*(pl8*(1-pl8)/n0)^(0.5)*1.96;
    pb1=pb1+rand()*(pb1*(1-pb1)/n0)^(0.5)*1.96;
    pb2=pb2+rand()*(pb2*(1-pb2)/n0)^(0.5)*1.96;
    pb3=pb3+rand()*(pb3*(1-pb3)/n0)^(0.5)*1.96;
    ppd=ppd+rand()*(ppd*(1-ppd)/n0)^(0.5)*1.96;
    
%阶段一 对零配件到半成品做决策
%1-1 决定半成品1的三个零件是否检验
T1=zeros(8,1);
k=lb1+lb2+lb3+lb4+lb5+lb6+lb7+lb8+bm1+bm2+bm3;
k1=bm1+(lb1+lb2+lb3+bm1)*(cl+pm)/k;
T1(1)=-(pl1+pl2+pl3-pl1*pl2-pl1*pl3-pl2*pl3+pl1*pl2*pl3)*n*k1 ;
T1(2)=-lc1*n-(pl2+pl3-pl2*pl3)*n*k1;
T1(3)=-lc2*n-(pl1+pl3-pl1*pl3)*n*k1;
T1(4)=-lc3*n-(pl2+pl1-pl2*pl1)*n*k1;
T1(5)=-(lc1+lc2)*n-pl3*n*k1;
T1(6)=-(lc2+lc3)*n-pl1*n*k1;
T1(7)=-(lc1+lc3)*n-pl2*n*k1;
T1(8)=-(lc1+lc2+lc3)*n;
[t11,ind]=max(T1);
if ind==1
    plan(1,i)=0;plan(2,i)=0;plan(3,i)=0;
    l1=0;l2=0;l3=0;
    elseif ind==2
    plan(1,i)=1;plan(2,i)=0;plan(3,i)=0;
    l1=1;l2=0;l3=0;
    elseif ind==3
     plan(1,i)=0;plan(2,i)=1;plan(3,i)=0;
    l1=0;l2=1;l3=0;
    elseif ind==4
     plan(1,i)=0;plan(2,i)=0;plan(3,i)=1;
    l1=0;l2=0;l3=1;
    elseif ind==5
     plan(1,i)=1;plan(2,i)=1;plan(3,i)=0;
    l1=1;l2=1;l3=0;
   elseif ind==6
     plan(1,i)=0;plan(2,i)=1;plan(3,i)=1;
    l1=0;l2=1;l3=1;
    elseif ind==7
     plan(1,i)=1;plan(2,i)=0;plan(3,i)=1;
    l1=1;l2=0;l3=1;
    elseif ind==8
     plan(1,i)=1;plan(2,i)=1;plan(3,i)=1;
    l1=1;l2=1;l3=1;
end
DB1=(l1*l2*l3)*pb1+(l1*l2*(1-l3))*((1-pl3)*pb1+pl3)+(l1*l3*(1-l2))*((1-pl2)*pb1+pl2)+(l2*l3*(1-l1))*((1-pl1)*pb1+pl1)+(l1*(1-l2)*(1-l3))*((1-pl2)*(1-pl3)*pb1+pl2+pl3-pl2*pl3)+(l2*(1-l1)*(1-l3))*((1-pl1)*(1-pl3)*pb1+pl1+pl3-pl1*pl3)+(l3*(1-l1)*(1-l2))*((1-pl2)*(1-pl1)*pb1+pl2+pl1-pl2*pl1)+(1-l1)*(1-l2)*(1-l3)*((1-pl1)*(1-pl2)*(1-pl3)*pb1+pl1+pl2+pl3-pl1*pl2-pl1*pl3-pl2*pl3+pl1*pl2*pl3);
n11=n-max(n*l1*pl1,max(n*l2*pl2,n*l3*pl3));
t=t+t11;

%1_2 对半成品1是否检查
T2=zeros(2,1);
T2(1)=-n11*DB1*(cl+pm);
T2(2)=-n11*bc1;
[t12,ind]=max(T2);
if ind==1
    plan(4,i)=0;
    B1=0;
elseif ind==2
   plan(4,i)=1;
    B1=1;
end
n12=n11-n11*B1*DB1;
t=t+t12;

%1_3 对次半成品1是否拆解
T3=zeros(2,1);
DBL1=pl1/DB1*(1-l1);
DBL2=pl2/DB1*(1-l2);
DBL3=pl3/DB1*(1-l3);
T3(1)=0;
T3(2)=-n11*DB1*((bb1+bm1)-(1-DBL1)*(1-DBL2)*(1-DBL3)*(1-pb1)/k*(lb1+lb2+lb3+bm1)*cp);
[t13,ind]=max(T3);
if ind==1
    plan(5,i)=0;
    AB1=0;
elseif ind==2
    plan(5,i)=1;
    AB1=1;
end
t=t+t13;
n13=B1*n12+(1-B1)*n11+AB1*n11;

%2-1 决定半成品2的三个零件是否检验
T1=zeros(8,1);
k=(lb1+lb2+lb3+lb4+lb5+lb6+lb7+lb8+bm1+bm2+bm3);
k2=bm2+(lb4+lb5+lb6+bm2)*(cl+pm)/k;
T1(1)=-(pl4+pl5+pl6-pl4*pl5-pl4*pl6-pl5*pl5+pl4*pl5*pl6)*n*k2 ;
T1(2)=-lc4*n-(pl4+pl5-pl5*pl6)*n*k2;
T1(3)=-lc5*n-(pl4+pl6-pl4*pl6)*n*k2;
T1(4)=-lc6*n-(pl4+pl5-pl4*pl5)*n*k2;
T1(5)=-(lc4+lc5)*n-pl6*n*k2;
T1(6)=-(lc5+lc6)*n-pl4*n*k2;
T1(7)=-(lc4+lc6)*n-pl5*n*k2;
T1(8)=-(lc4+lc5+lc6)*n;
[t21,ind]=max(T1);
if ind==1
    plan(6,i)=0;plan(7,i)=0;plan(8,i)=0;
    l4=0;l5=0;l6=0;
    elseif ind==2
    plan(6,i)=1;plan(7,i)=0;plan(8,i)=0;
    l4=1;l5=0;l6=0;
    elseif ind==3
    plan(6,i)=0;plan(7,i)=1;plan(8,i)=0;
    l4=0;l5=1;l6=0;
    elseif ind==4
    plan(6,i)=0;plan(7,i)=0;plan(8,i)=1;
    l4=0;l5=0;l6=1;
    elseif ind==5
    plan(6,i)=1;plan(7,i)=1;plan(8,i)=0;
    l4=1;l5=1;l6=0;
   elseif ind==6
    plan(6,i)=0;plan(7,i)=1;plan(8,i)=1;
    l4=0;l5=1;l6=1;
    elseif ind==7
    plan(6,i)=1;plan(7,i)=0;plan(8,i)=1;
    l4=1;l5=0;l6=1;
    elseif ind==8
    plan(6,i)=1;plan(7,i)=1;plan(8,i)=1;
   l4=1;l5=1;l6=1;
end
DB2=(l4*l5*l6)*pb2+(l4*l5*(1-l6))*((1-pl6)*pb2+pl6)+(l4*l6*(1-l5))*((1-pl5)*pb2+pl5)+(l5*l6*(1-l4))*((1-pl4)*pb2+pl4)+(l4*(1-l5)*(1-l6))*((1-pl5)*(1-pl6)*pb2+pl5+pl6-pl5*pl6)+(l5*(1-l4)*(1-l6))*((1-pl4)*(1-pl6)*pb2+pl4+pl6-pl4*pl6)+(l6*(1-l4)*(1-l5))*((1-pl5)*(1-pl4)*pb2+pl5+pl4-pl5*pl4)+(1-l4)*(1-l5)*(1-l6)*((1-pl4)*(1-pl5)*(1-pl6)*pb2+pl4+pl5+pl6-pl4*pl5-pl4*pl6-pl5*pl6+pl4*pl5*pl6);
n21=n-max(n*l4*pl4,max(n*l5*pl5,n*l6*pl6));
t=t+t21;

%2_2 对半成品2是否检查
T2=zeros(2,1);
T2(1)=-n21*DB2*(cl+pm);
T2(2)=-n21*bc2;
[t22,ind]=max(T2);
if ind==1
    plan(9,i)=0;
    B2=0;
elseif ind==2
    plan(9,i)=1;
    B2=1;
end
n22=n21-n21*B2*DB2;
t=t+t22;

%2_3 对次半成品2是否拆解
T3=zeros(2,1);
DBL4=pl4/DB2*(1-l4);
DBL5=pl5/DB2*(1-l5);
DBL6=pl6/DB2*(1-l6);
T3(1)=0;
T3(2)=-n21*DB2*((bb2+bm2)-(1-DBL4)*(1-DBL5)*(1-DBL6)*(1-pb2)/k*(lb4+lb5+lb6+bm2)*cp);
[t23,ind]=max(T3);
if ind==1
    plan(10,i)=0;
    AB2=0;
elseif ind==2
    plan(10,i)=1;
    AB2=1;
end
t=t+t23;
n23=B2*n22+(1-B2)*n21+AB2*n21;

%3_1 对半成品3的两个零件是否检测
T1=zeros(4,1);
k3=bm3+(lb7+lb8+bm3)*(cl+pm)/k;
T1(1)=-(pl7+pl8-pl7*pl8)*n*k3;
T1(2)=-lc7*n-n*k3*pl8;
T1(3)=-lc8*n-n*k3*pl7;
T1(4)=-(lc7+lc8)*n;
[t31,ind]=max(T1);
if ind==1
    plan(11,i)=0;plan(12,i)=0;
    l7=0;
    l8=0;
    DB3=(1-pl7)*(1-pl8)*pb3+pl7+pl8-pl7*pl8;
elseif ind==2
    plan(11,i)=1;plan(12,i)=0;
    l7=1;
    l8=0;
    DB3=(1-pl7)*pb3+pl7;
elseif ind==3
    plan(11,i)=0;plan(12,i)=1;
    l7=0;
    l8=1;
    DB3=(1-pl8)*pb3+pl8;
elseif ind==4
    plan(11,i)=1;plan(12,i)=1;
    l7=1;
    l8=1;
    DB3=pb3;
end
t=t+t31;
n31=n-max(n*pl7*l7,n*pl8*l8);

%3_2 对半成品3是否检测
T2=zeros(2,1);
T2(1)=-n31*DB3*(cl+pm);
T2(2)=-n31*bc3;
[t32,ind]=max(T2);
if ind==1
    plan(13,i)=0;
    B3=0;
elseif ind==2
    plan(13,i)=1;
    B3=1;
end
n32=n31-n31*B3*DB3;
t=t+t32;

%3_3 对次半成品3是否拆解
T3=zeros(2,1);
DBL7=pl7/DB3*(1-l7);
DBL8=pl8/DB3*(1-l8);
T3(1)=0;
T3(2)=-n31*DB3*((bb3+bm3)-(1-DBL7)*(1-DBL8)*(1-pb3)/k*(lb7+lb8+bm3)*cp);
[t33,ind]=max(T3);
if ind==1
    plan(14,i)=0;
    AB3=0;
elseif ind==2
    plan(14,i)=1;
    AB3=1;
end
t=t+t33;
n33=B3*n32+(1-B3)*n31+AB3*n31;

%阶段二 对成品是否检测和是否拆解
%对成品是否检测
dB1=1-(n12+AB1*(1-DBL1)*(1-DBL2)*(1-DBL3)*(1-pb1))/n13;
dB2=1-(n22+AB2*(1-DBL4)*(1-DBL5)*(1-DBL6)*(1-pb2))/n23;
dB3=1-(n32+AB3*(1-DBL7)*(1-DBL8)*(1-pb3))/n33;
DC1=(B1*B2*B3)*ppd+(B1*B2*(1-B3))*((1-dB3)*ppd+dB3)+(B1*B3*(1-B2))*((1-dB2)*dB1+dB2)+(B2*B3*(1-B1))*((1-dB1)*ppd+dB1)+(B1*(1-B2)*(1-B3))*((1-dB2)*(1-dB3)*ppd+dB2+dB3-dB2*dB3)+(B2*(1-B1)*(1-B3))*((1-dB1)*(1-dB3)*ppd+dB1+dB3-dB1*dB3)+(B3*(1-B1)*(1-B2))*((1-dB2)*(1-dB1)*ppd+dB2+dB1-dB2*dB1)+(1-B1)*(1-B2)*(1-B3)*((1-dB1)*(1-dB2)*(1-dB3)*ppd+dB1+dB2+dB3-dB1*dB2-dB1*dB3-dB2*dB3+dB1*dB2*dB3);
n3=min(n13,min(n23,n33));
T2=zeros(2,1);
T2(1)=-n3*DB3*cl;
T2(2)=-n3*pc;
[t2,ind]=max(T2);
if ind==1
    plan(15,i)=0;
elseif ind==2
    plan(15,i)=1;
end
t=t+t2;

%对成品是否拆解
DCB1=dB1/DC1*(1-B1);
DCB2=dB2/DC1*(1-B2);
DCB3=dB3/DC1*(1-B3);
T3=zeros(2,1);
T3(1)=0;
T3(2)=-n31*DC1*((pb+pm)-(1-DCB1)*(1-DCB2)*(1-DCB3)*(1-ppd)*cp);
[t3,ind]=max(T3);
if ind==1
    plan(16,i)=0;
elseif ind==2
    plan(16,i)=1;
end
t=t+t3;
target=t/n;
end
end
