syms w t;
gate = @(low, high, t) heaviside(t - low) - heaviside(t - high);
fs = gate(-2, -1, t) * (t + 2) + gate(-1, 1, t) * 1 + gate(1, 2, t) * (2 - t);
F = fourier(fs, t, w);

figure;
subplot(2, 1, 1);
fplot(abs(F), [-10, 10]);
title('Amplitude Spectrum');

f = ifourier(F, w, t);
subplot(2, 1, 2);
fplot(f, [-5, 5]);
title('Time Domain Signal');
grid on;