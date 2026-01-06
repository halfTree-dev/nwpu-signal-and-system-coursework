gate = @(low, high, t) double(t >= low & t < high);
f = @(t) gate(-2, -1, t) .* (t + 2) + gate(-1, 1, t) .* 1 + gate(1, 2, t) .* (2 - t);

Ts = 0.05;
n = -100 : 100;
fs = f(n * Ts);

tic
N = 1024;
F = fftshift(fft(fs, N));
toc
disp("FFT computation time: " + toc + " seconds");

omega_length = 2 * pi / Ts;
Omega = omega_length / N;
omega = (0 : N-1) * Omega - omega_length / 2;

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