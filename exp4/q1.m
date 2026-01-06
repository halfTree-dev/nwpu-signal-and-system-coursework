syms s t;
f = sin(2 * pi * (t - 1)) / (pi * (t - 1));
F = fourier(f, t, s);

figure;
grid on;
subplot(2, 1, 1);
fplot(abs(F), [-10, 10]);
title('Amplitude Spectrum');

subplot(2, 1, 2);
fplot(angle(F), [-10, 10]);
title('Phase Spectrum');