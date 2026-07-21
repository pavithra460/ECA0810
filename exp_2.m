clc;
clear;
close all;

% Parameters
Am = 1;
Ac = 1;
fm = 5;
fc = 50;
beta = 5;
kp = 5;
fs = 1000;

t = 0:1/fs:1;

% Message Signal
m = Am * cos(2*pi*fm*t);

% Carrier Signal
c = Ac * cos(2*pi*fc*t);

% FM Signal
fm_sig = Ac * cos(2*pi*fc*t + beta*sin(2*pi*fm*t));

% Plotting
figure('Name','FM Modulation','NumberTitle','off');

subplot(3,1,1);
plot(t,m);
title('Message Signal');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;

subplot(3,1,2);
plot(t,c);
title('Carrier Signal');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;

subplot(3,1,3);
plot(t,fm_sig);
title('FM Signal');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;