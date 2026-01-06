% 采样
Ts = 0.05;
n = -100 : 100;
fs = sinc(n * Ts);

% 傅里叶变换
N = 1024;
F = fftshift(fft(fs, N));
% 注：fftshift 将零频率分量移到频谱中心

% 傅里叶反变换
f_reconstructed = real(ifft(ifftshift(F)));
% 对离散频谱作傅里叶反变换
t_reconstructed = (0 : N-1) * Ts + n(1) * Ts;


figure;
subplot(2, 1, 1);
t = -10 : 0.01 : 10;
plot(t, sinc(t), 'b-', 'LineWidth', 1.5); hold on;
scatter(n * Ts, fs, 'r', 'LineWidth', 1.5);

plot(t_reconstructed, f_reconstructed, 'g--', 'LineWidth', 1);
legend('Original Signal', 'Sampled Sequence', 'Reconstructed Signal');
title('Signal Sampling and Reconstruction');
grid on;

subplot(2, 1, 2);
sinc_at_reconstructed = sinc(t_reconstructed);
error = f_reconstructed - sinc_at_reconstructed;
plot(t_reconstructed, error, 'r-', 'LineWidth', 1.5);
title('Reconstruction Error');
grid on;
