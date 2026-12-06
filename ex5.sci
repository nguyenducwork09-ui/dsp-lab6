funcprot(0);
clear; clc;

function p = phase_spec(X)
    p = atan(imag(X), real(X));
    p(abs(X) < 1e-9) = 0;
endfunction

function plot_spec(w, X, nc, idx, ttl)
    subplot(2, nc, idx);
    plot(w / %pi, abs(X), "b-");
    xgrid();
    title("Pho bien do - " + ttl);
    xlabel("w / pi");
    ylabel("|.|");

    subplot(2, nc, idx + nc);
    plot(w / %pi, phase_spec(X), "r-");
    xgrid();
    title("Pho pha - " + ttl);
    xlabel("w / pi");
    ylabel("rad");
endfunction

w = linspace(-%pi, %pi, 1000);
ejw = exp(-%i * w);

X = 1 ./ (1 - 0.5 * ejw);
H = 1 + ejw;
Y = H .* X;

N = 80;
n = 0:N - 1;
y = 3 * 0.5 .^ n;
y(1) = 1;                         // y(0) = 1
Y_sum = y * exp(-%i * n' * w);
mprintf("Sai lech Y = H.X so voi tong y(n): %e\n", max(abs(Y - Y_sum)));

xn = 0.5 .^ n;
hn = [1 1];
yc = convol(hn, xn);
mprintf("Sai lech y(n) so voi chap (n < N): %e\n", max(abs(yc(1:N) - y)));

scf(0);
clf();
plot_spec(w, X, 3, 1, "X(w)");
plot_spec(w, H, 3, 2, "H(w)");
plot_spec(w, Y, 3, 3, "Y(w)");

scf(1);
clf();
plot2d3(0:15, y(1:16), style = 2);
xgrid();
title("Tin hieu ra y(n)");
xlabel("n");
ylabel("y(n)");
