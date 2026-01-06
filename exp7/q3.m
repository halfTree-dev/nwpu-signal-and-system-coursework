f = @(t) heaviside(t + 0.5) - heaviside(t - 0.5);
f_2 = @(t) f(t / 2);
f_3 = @(t) f(2 * t);

Ts = 0.05;
n = -100 : 100;

fs = f(n * Ts);
fs_2 = f_2(n * Ts);
fs_3 = f_3(n * Ts);

N = 1024;
F = fftshift(fft(fs, N));
F_2 = fftshift(fft(fs_2, N));
F_3 = fftshift(fft(fs_3, N));

omega_length = 2 * pi / Ts;
Omega = omega_length / N;
omega = (0 : N-1) * Omega - omega_length / 2;

figure;
subplot(2, 1, 1);
grid on;
hold on;
plot(omega, abs(F), 'b-', 'LineWidth', 1.5);
plot(omega, abs(F_2), 'r-', 'LineWidth', 1.5);
plot(omega, abs(F_3), 'g-', 'LineWidth', 1.5);
legend('F(\omega)', 'F_2(\omega)', 'F_3(\omega)');
hold off;

subplot(2, 1, 2);
plot(n * Ts, fs, 'b-o', 'LineWidth', 1.5); hold on;