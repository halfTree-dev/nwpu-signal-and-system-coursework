syms t w;
R = 10;
L = 1i * 0.1 * w;
C = 1 / (1i * 0.1 * w);

parrallel = @(Z1, Z2) (Z1 * Z2) / (Z1 + Z2);

H = parrallel(L, C) / (R + parrallel(L, C));

figure;
subplot(2, 1, 1);
fplot(abs(H), [-50, 50]);
title('Amplitude Spectrum of H(w)');
subplot(2, 1, 2);
fplot(angle(H), [-50, 50]);
title('Phase Spectrum of H(w)');
