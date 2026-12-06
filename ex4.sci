funcprot(0);
clear; clc;

function p = phase_spec(X)
    p = atan(imag(X), real(X));
    p(abs(X) < 1e-9) = 0;
endfunction

w = linspace(-%pi, %pi, 1000);
H = 1 ./ (1 + 0.1 * exp(-%i * w) + 0.2 * exp(-%i * 2 * w));

N = 200;
n = 0:N - 1;
hn = filter(1, [1 0.1 0.2], [1, zeros(1, N - 1)]);
mprintf("h(0..5) = %s\n", strcat(string(hn(1:6)), "  "));
H_sum = hn * exp(-%i * n' * w);
mprintf("Sai lech cong thuc - tong h(n): %e\n", max(abs(H - H_sum)));

scf(0);
clf();
subplot(2, 1, 1);
plot(w / %pi, abs(H), "b-");
xgrid();
title("Pho bien do |H(w)|");
xlabel("w / pi");
ylabel("|H(w)|");

subplot(2, 1, 2);
plot(w / %pi, phase_spec(H), "r-");
xgrid();
title("Pho pha arg H(w)");
xlabel("w / pi");
ylabel("rad");
