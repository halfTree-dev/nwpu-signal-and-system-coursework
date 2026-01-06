f_1 = @(t) heaviside(t + 1) - heaviside(t - 1);

gate = @(low, high, x) double(x >= low & x < high);
f_2 = @(t) gate(-3, -2, t) .* (t + 3) + gate(-2, 0, t) + gate(0, 1, t) .* (1 - t);

t = -5 : 0.01 : 5;
conv_val = conv(f_1(t), f_2(t), "same");

figure;
plot(t, conv_val, 'c-', 'LineWidth', 1.5);