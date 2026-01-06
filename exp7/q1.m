Ts = 0.05;
n = -100 : 100;
fs = 2 .* sinc(2 .* (n * Ts - 1));

tic
N = 1024;
F = fftshift(fft(fs, N));
toc
disp("FFT computation time: " + toc + " seconds");

omega_length = 2 * pi / Ts;
% omega_length 是采样角频率，2*pi 是 DTFT 的周期
Omega = omega_length / N;
% 有 N 个频点，所以每个频点间隔为 Omega

omega = (0 : N-1) * Omega - omega_length / 2;
% 以此构建频率轴，范围为 [-omega_length/2, omega_length/2)

figure;
grid on;
plot(omega, abs(F), 'b-', 'LineWidth', 1.5);

tic
F_traditional = zeros(1, N);
for k = 1 : N
    sum = 0;
    for m = 1 : length(fs)
        sum = sum + fs(m) * exp(-1j * ( ( (k-1) - N/2 ) * Omega ) * ( (m - 1 + n(1)) * Ts ) );
    end
    F_traditional(k) = sum;
end
toc
disp("Traditional DFT computation time: " + toc + " seconds");