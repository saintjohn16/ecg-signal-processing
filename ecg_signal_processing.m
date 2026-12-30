% ECG processing using MATLAB
% Biomedical Engineering Portfolio Project
% Objective: ECG filtering and heart rate estimation
clear;
clc;
close all;
% Sampling Parameters
Fs = 500;
duration = 10;
t = 0:1/Fs:duration-1/Fs;
N = length(t);
disp(N);
%Calculate sampling interval
dt = 1/Fs;
disp(dt);
%% Generate a Basic Signal
A = 1;
f = 1;
signal = A*sin(2*pi*f*t);
%% Visualize the Signal
figure;
plot(t, signal);
xlabel('Time (s)');
ylabel('Amplitude');
title('simulated Sinusoidal Signal');
grid on;

%% Generate the R-wave
A_R = 1;
mu_R = 0.4;
sigma_R = 0.025;
R = A_R * exp(-((t-mu_R).^2)/(2*sigma_R^2));
figure;
plot(t,R);
xlabel('Time (s)');
ylabel('Amplitude (mV)');
title('simulated R-wave');
xlim([0 1]);
grid on;
%% Generate a P-wave
A_P = 0.15;
mu_P = 0.2;
sigma_P = 0.04;
P = A_P *exp(-((t-mu_P).^2)/(2*sigma_P^2));
%% Compare P-wave and R-wave

figure;
plot(t,P,'b','LineWidth',2);
hold on;
plot(t,R,'r','LineWidth',2);

xlabel('Time (s)');
ylabel('Amplitude (mV)');
title('Comparison of P-wave and R-wave');
legend('P-wave','R-wave');
xlim([0 1]);
grid on;
hold off;
%%Generate the Q-wave
A_Q = -0.25;
mu_Q = 0.35;
sigma_Q = 0.015;
Q = A_Q * exp(-((t-mu_Q).^2)/(2*sigma_Q^2));
%% Combine ECG Components
ECG_partial = P + Q + R;
figure;
plot(t, ECG_partial, 'b', 'LineWidth',2);
xlabel('Time (s)');
ylabel('Amplitude (mV)');
title('Partial ECG waveform');
xlim([0 1]);
grid on;

%% Generate S-wave

A_S = -0.35;
mu_S = 0.45;
sigma_S = 0.015;
S= A_S * exp(-((t-mu_S).^2)/(2*sigma_S^2));
%% Combine ECG Components
ECG_partial = P + Q + R + S;
figure;
plot(t, ECG_partial, 'b', 'LineWidth',2);
xlabel('Time (s)');
ylabel('Amplitude (mV)');
title('Partial ECG waveform');
xlim([0 1]);
grid on;

%% Generate T-wave

A_T = 0.30;
mu_T = 0.65;
sigma_T = 0.06;

T = A_T * exp(-((t-mu_T).^2)/(2*sigma_T^2));

%% Complete ECG Waveform

ECG_clean = P + Q + R + S + T;

figure;
plot(t,ECG_clean,'b','LineWidth',2);
xlabel('Time (s)');
ylabel('Amplitude (mV)');
title('Simulated ECG Waveform');
xlim([0 1]);
grid on;

%% Generate Continuous ECG Signal

heart_rate = 60;
beat_period = 60/heart_rate;
samples_per_beat = round(Fs*beat_period);

single_beat = ECG_clean(1:samples_per_beat);

ECG_clean = repmat(single_beat,1,ceil(N/samples_per_beat));
ECG_clean = ECG_clean(1:N);

figure;
plot(t,ECG_clean,'b','LineWidth',1.5);
xlabel('Time (s)');
ylabel('Amplitude (mV)');
title('Continuous Simulated ECG Signal');
grid on;
%% Introduce Artificial Noise

rng(1);

random_noise = 0.05*randn(size(t));
powerline_noise = 0.1*sin(2*pi*60*t);

ECG_noisy = ECG_clean + random_noise + powerline_noise;

%% Apply Digital Filtering

[b,a] = butter(4,40/(Fs/2),'low');

ECG_filtered = filtfilt(b,a,ECG_noisy);

%% Compare ECG Signals

figure;

subplot(3,1,1);
plot(t,ECG_clean,'b');
title('Original ECG Signal');
ylabel('mV');
grid on;

subplot(3,1,2);
plot(t,ECG_noisy,'r');
title('Noisy ECG Signal');
ylabel('mV');
grid on;

subplot(3,1,3);
plot(t,ECG_filtered,'g');
title('Filtered ECG Signal');
xlabel('Time (s)');
ylabel('mV');
grid on;
%% Detect R-peaks

[peaks,locations] = findpeaks(ECG_filtered, ...
    'MinPeakHeight',0.5, ...
    'MinPeakDistance',round(0.6*Fs));

%% Calculate Heart Rate

RR_intervals = diff(locations)/Fs;
estimated_HR = 60/mean(RR_intervals);

%% Evaluate Filtering Performance

RMSE_noisy = sqrt(mean((ECG_noisy-ECG_clean).^2));
RMSE_filtered = sqrt(mean((ECG_filtered-ECG_clean).^2));

%% Display Results

fprintf('\nECG ANALYSIS RESULTS\n');
fprintf('--------------------------\n');
fprintf('Detected heartbeats: %d\n',length(peaks));
fprintf('Expected heart rate: %.2f BPM\n',heart_rate);
fprintf('Estimated heart rate: %.2f BPM\n',estimated_HR);
fprintf('RMSE before filtering: %.4f mV\n',RMSE_noisy);
fprintf('RMSE after filtering: %.4f mV\n',RMSE_filtered);

%% Visualize Detected R-peaks

figure;
plot(t,ECG_filtered,'b','LineWidth',1.5);
hold on;
plot(t(locations),peaks,'ro','MarkerSize',7);
xlabel('Time (s)');
ylabel('Amplitude (mV)');
title('ECG R-peak Detection');
legend('Filtered ECG','Detected R-peaks');
grid on;
hold off;

%% Export Project Figures

exportgraphics(figure(6),'ecg_waveform.png','Resolution',300);

exportgraphics(figure(7),'continuous_ecg.png','Resolution',300);

exportgraphics(figure(8),'ecg_filtering.png','Resolution',300);

exportgraphics(figure(9),'r_peak_detection.png','Resolution',300);