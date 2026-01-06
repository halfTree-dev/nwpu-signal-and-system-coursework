K = 1;
a = 0.5;
w = 10;
E = 1;
Tau = 2;
t = 0:0.01:50;
t_1 = -2 * pi:0.01: 2 * pi;
t_2 = -5:0.01:5;

f_1 = K * exp(a * t);
f_2 = K * exp(-a * t);
f_3 = K * exp(a * t) .* sin(w * t);
f_4 = K * exp(-a * t) .* sin(w * t);
f_5 = sinc(t_1);
f_6 = E * exp(-(t_2/Tau) .^ 2);

subplot(2, 3, 1);
plot(t, f_1);
subplot(2, 3, 2);
plot(t, f_2);
subplot(2, 3, 3);
plot(t, f_3);
subplot(2, 3, 4);
plot(t, f_4);
subplot(2, 3, 5);
plot(t_1, f_5);
subplot(2, 3, 6);
plot(t_2, f_6);