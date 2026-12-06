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
    title("Pho bien do |X(w)| - " + ttl);
    xlabel("w / pi");
    ylabel("|X(w)|");

    subplot(2, nc, idx + nc);
    plot(w / %pi, phase_spec(X), "r-");
    xgrid();
    title("Pho pha arg X(w) - " + ttl);
    xlabel("w / pi");
    ylabel("rad");
endfunction

w = linspace(-%pi, %pi, 1000);
ejw = exp(-%i * w);            // e^{-jw}

X1 = 1 ./ (1 - 0.1 * ejw);

X2 = zeros(w);
for k = 0:3
    X2 = X2 + exp(-%i * w * k);
end

X2_cf = exp(-%i * 1.5 * w) .* sin(2 * w) ./ sin(w / 2);
mprintf("Sai lech dang dong - tong (X2): %e\n", max(abs(X2 - X2_cf)));

n = 0:199;
X1_sum = (0.1 .^ n) * exp(-%i * n' * w);
mprintf("Sai lech cong thuc - tong (X1): %e\n", max(abs(X1 - X1_sum)));

scf(0);
clf();
plot_spec(w, X1, 2, 1, "x1(n)");
plot_spec(w, X2, 2, 2, "x2(n)");
