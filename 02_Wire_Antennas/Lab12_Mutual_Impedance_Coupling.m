clear all; close all; clc;

% 1. Parameters Definition and User Input
f_GHz = input('Insert the frequency f in GHz: ');
f = f_GHz * 1e9;

c = 3e8;
lambda = c / f;
l = lambda / 2;         % Dipole length L = lambda/2
eta = 120 * pi;
k = (2 * pi) / lambda;

% Normalized distance vector d/lambda (from 0.01 to 15 lambda)
d = linspace(0.01 * lambda, 15 * lambda, 500);

% Phase arguments setup
mu0 = k * d;
mu1 = k * (sqrt(d.^2 + l^2) + l);
mu2 = k * (sqrt(d.^2 + l^2) - l);

% 2. Cosine Integral Ci(u) and Sine Integral Si(u) Definitions
Ci = @(u) 0.5772156649 + log(u) - arrayfun(@(uu) integral(@(y) (1 - cos(y))./y, 0, uu), u);
Si = @(u) arrayfun(@(uu) integral(@(y) sin(y)./y, 0, uu), u);

% 3. Mutual Resistance and Reactance Calculation
R12 = (eta / (4 * pi)) * (2 * Ci(mu0) - Ci(mu1) - Ci(mu2));
X12 = -(eta / (4 * pi)) * (2 * Si(mu0) - Si(mu1) - Si(mu2));
Z12 = R12 + 1i * X12;

% 4. 2D Plot: Resistance R12 and Reactance X12 vs d/lambda
figure('Color', 'w', 'Name', 'Resistance and Reactance (2D)');
plot(d / lambda, R12, 'b', 'LineWidth', 2); hold on;
plot(d / lambda, X12, 'r', 'LineWidth', 2);
title('Mutual Impedance Components R_{12} and X_{12}');
xlabel('Normalized Distance (d/\lambda)');
ylabel('Impedance [\Omega]');
legend('Mutual Resistance R_{12}', 'Mutual Reactance X_{12}');
grid on;

% 5. 3D Plot: Trajectory Evolution of Complex Z12 Vector
figure('Color', 'w', 'Name', '3D Mutual Impedance Z12');
plot3(d / lambda, R12, X12, 'b', 'LineWidth', 2);
grid on; hold on;
xlabel('Normalized Distance (d/\lambda)');
ylabel('Resistance R_{12} [\Omega]');
zlabel('Reactance X_{12} [\Omega]');
title('3D Trajectory Evolution of Mutual Impedance Z_{12}');
view(45, 30);