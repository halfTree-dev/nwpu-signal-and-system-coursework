syms w t;
F = -1j * 2 * w / (16 + w^2);
f = ifourier(F, w, t);

figure;
fplot(f, [-5, 5]);
title('Time Domain Signal');
xlabel('t (s)');
ylabel('f(t)');
grid on;
