gate = @(low, high, x) double(x >= low & x < high);
f = @(t) gate(-1, 0, t) * 2 + gate(0, 1, t) * 1 + gate(1, 2, t) * 2;

Ts = 0.05;
n = -40 : 40;
fs = f(n * Ts);

N = 1024;
F = fftshift(fft(fs, N));

f_reconstructed = real(ifft(ifftshift(F)));
t_reconstructed = (0 : N-1) * Ts + n(1) * Ts;

figure;
subplot(2, 1, 1);
t = -1 : 0.01 : 2;
plot(t, f(t), 'b-', 'LineWidth', 1.5); hold on;
scatter(n * Ts, fs, 'r', 'LineWidth', 1.5);

plot(t_reconstructed, f_reconstructed, 'g--', 'LineWidth', 1);
legend('Original Signal', 'Sampled Sequence', 'Reconstructed Signal');
title('Signal Sampling and Reconstruction');
grid on;

subplot(2, 1, 2);
f_at_reconstructed = f(t_reconstructed);
error = f_reconstructed - f_at_reconstructed;
plot(t_reconstructed, error, 'r-', 'LineWidth', 1.5);
title('Reconstruction Error');
grid on;
