syms t;
f = 2*exp(i*(t+pi/4));

subplot(2, 2, 1);
fplot(t, real(f));
subplot(2, 2, 2);
fplot(t, imag(f));
subplot(2, 2, 3);
fplot(t, angle(f));
subplot(2, 2, 4);
fplot(t, abs(f));