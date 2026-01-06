f_1 = @(t) heaviside(t) - heaviside(t - 2);
f_2 = @(t) heaviside(t) + heaviside(t - 1) - heaviside(t - 2) - heaviside(t - 3);

t = -5 : 0.01 : 5;
conv_val = conv(f_1(t), f_2(t), "same");

figure;
plot(t, conv_val, 'm-', 'LineWidth', 1.5);