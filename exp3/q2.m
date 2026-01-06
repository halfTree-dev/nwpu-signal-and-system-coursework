syms s t;
H = tf([4, 16], [1, 16, 48]);

[h, t] = impulse(H);
subplot(1, 3, 1);
grid on;
hold on;
plot(t, h);
title("f(t) = delta(t)");

[y, t] = step(H);
subplot(1, 3, 2);
grid on;
hold on;
plot(t, y);
title("f(t) = U(t)");

f = 12 .* heaviside(t);
[y, t] = lsim(H, f, t );
subplot(1, 3, 3);
grid on;
hold on;
plot(t, y);
title("f(t) = 12U(t)");