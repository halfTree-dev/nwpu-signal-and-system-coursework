syms t y;
f_1 = (2-exp(-2*t)) * heaviside(t);
f_2 = cos(pi*t/2)*(heaviside(t)-heaviside(t-4));
f_3 = exp(t)*cos(t)*heaviside(t);
f_4 = 2/3*t*heaviside(t+2);

subplot(2,2,1);
grid on;
fplot(t, f_1);
subplot(2,2,2);
grid on;
fplot(t, f_2);
subplot(2,2,3);
grid on;
fplot(t, f_3);
subplot(2,2,4);
grid on;
fplot(t, f_4);