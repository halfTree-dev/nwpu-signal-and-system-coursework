f_1 = @(t) heaviside(t) - heaviside(t - 2);
f_2 = @(t) heaviside(t + 3) - heaviside(t);

t = -10 : 0.01 : 10;
conv_1 = conv(f_1(t), f_1(t), "same");
conv_2 = conv(f_2(t), f_2(t), "same");
conv_3 = conv(f_1(t), f_2(t), "same");

figure;
subplot(3, 1, 1);
plot(t, conv_1, 'b-', 'LineWidth', 1.5);

subplot(3, 1, 2);
plot(t, conv_2, 'r-', 'LineWidth', 1.5);

subplot(3, 1, 3);
plot(t, conv_3, 'g-', 'LineWidth', 1.5);