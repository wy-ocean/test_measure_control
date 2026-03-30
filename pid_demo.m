% 测控专业最简PID仿真
clear; clc; close all;

% PID参数（你可以随便调）
Kp = 1.5;
Ki = 0.5;
Kd = 0.1;

% 建立PID控制器
C = pid(Kp, Ki, Kd);

% 被控对象（一阶惯性环节，典型温度/液位/电机模型）
G = tf(1, [1 1]);

% 闭环系统
sys_cl = feedback(C*G, 1);

% 阶跃响应
figure;
step(sys_cl, 0:0.1:20);
title('PID 阶跃响应（测控典型仿真）');
grid on;
xlabel('时间 (s)');
ylabel('输出');
