syms s t;
H = tf([10, 0],[10, 10, 1000]);

[h, t] = impulse(H);
subplot(1, 2, 1);
grid on;
hold on;
plot(t,h);
title("f(t) = delta(t)");

[y, t] = step(H);
subplot(1, 2, 2);
grid on;
hold on;
plot(t,y);
title("f(t) = U(t)");