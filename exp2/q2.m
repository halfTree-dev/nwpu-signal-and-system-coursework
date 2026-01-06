syms t y;
f = 2 * heaviside(t) - heaviside(t-1) - heaviside(t-2);

subplot(2, 3, 1);
fplot(t, f);
subplot(2, 3, 2);
fplot(-t, f);
subplot(2, 3, 3);
fplot(t + 2, f);
subplot(2, 3, 4);
fplot(2 * t, f);
subplot(2, 3, 5);
fplot(0.5 * t, f);
subplot(2, 3, 6);
fplot(2 * t -2, f);