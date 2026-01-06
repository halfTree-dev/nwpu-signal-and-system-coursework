syms t w;
R = 20 * 10^3;
C = 1 / (1i * w * 10 * 10^-3);
H = C / (R + C);

f = heaviside(t) - heaviside(t - 1);
y = ifourier(H * fourier(f, t, w), w, t);

figure;
grid on;
fplot(real(y), [0, 5]);
title('Output Signal y(t)');