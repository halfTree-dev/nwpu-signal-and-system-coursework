syms w t;
gate = @(low, high, t) heaviside(t - low) - heaviside(t - high);

f = gate(-0.5, 0.5, t);
f_2 = gate(-0.5, 0.5, t / 2);
f_3 = gate(-0.5, 0.5, 2 * t);

F = fourier(f, t, w);
F_2 = fourier(f_2, t, w);
F_3 = fourier(f_3, t, w);

figure;
grid on;
subplot(3, 1, 1);
fplot(abs(F), [-10, 10]);
title('Amplitude Spectrum of f(t)');

subplot(3, 1, 2);
fplot(abs(F_2), [-10, 10]);
title('Amplitude Spectrum of f(t/2)');

subplot(3, 1, 3);
fplot(abs(F_3), [-10, 10]);
title('Amplitude Spectrum of f(2t)');