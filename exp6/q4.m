f_1 = @(t) (t - 1) .* (heaviside(t - 1) - heaviside(t - 3));
f_2 = @(t) heaviside(t + 2) - 2 * heaviside(t) + heaviside(t - 2);
t = -5 : 0.01 : 5;
conv_val = conv(f_1(t), f_2(t), "same");

figure;
plot(t, conv_val, 'b-', 'LineWidth', 1.5);