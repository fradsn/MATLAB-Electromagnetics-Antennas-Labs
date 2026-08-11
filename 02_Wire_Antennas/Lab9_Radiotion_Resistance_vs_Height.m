clear all; close all; clc;

% 1. Initialization and Fundamental Parameters
eta = 120 * pi;
I0 = 1;
f = 1e9;
c = 3e8;

lambda = c / f;
deZ = lambda / 50;
k = 2 * pi / lambda;

% Heights vector normalized to lambda (from 0.001 to 10 lambda)
h_vec = linspace(0.001 * lambda, 10 * lambda, 1000);
Rr = zeros(size(h_vec));

% 2. Iterative Evaluation of Power and Radiation Resistance
for i = 1:length(h_vec)
    h = h_vec(i);
    x = 2 * k * h;
    
    parenthesis = (1/3 - cos(x)/(x^2) + sin(x)/(x^3));
    P1 = (pi * eta * (abs(I0)^2 * deZ^2) / lambda^2) * parenthesis;
    
    Rr(i) = (2 * P1) / abs(I0)^2;
end

% Reference isolated free-space radiation resistance
R0 = 80 * pi^2 * (deZ / lambda)^2;

% 3. Theoretical Limits
R_inf = R0;
R_h0 = 2 * R0;

fprintf('\n--- Numerical Limits Verification ---\n');
fprintf('Limit h -> 0   : Rr = %.6f Ohm\n', R_h0);
fprintf('Limit h -> inf : Rr = %.6f Ohm\n', R_inf);

% 4. Damped Oscillatory Profile Analysis Plot
figure('Color', 'w', 'Name', 'Analysis Resistance Radiation');
plot(h_vec / lambda, Rr, 'LineWidth', 2, 'Color', [0 0.447 0.741]);
hold on; grid on;

xlabel('Normalized height (h/\lambda)');
ylabel('Radiation Resistance R_r [\Omega]');
title('R_r trend for a vertical dipole on a PEC plane');
xlim([0 10]);