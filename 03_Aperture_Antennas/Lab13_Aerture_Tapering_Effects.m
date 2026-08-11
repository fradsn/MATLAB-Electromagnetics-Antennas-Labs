clear all; close all; clc;

% 1. User Inputs and Parameters Setup
E0 = input('Insert the value of the module of the electric field: ');
f_GHz = input('Insert the value of frequency in GHz: ');

f = f_GHz * 1e9;
c = 3e8;
lambda = c / f;

a = 10 * lambda;      % Aperture width a = 10*lambda
r = 100 * lambda;     % Far-field observation distance
k = 2 * pi / lambda;

theta = linspace(0, pi/2, 1000);

% 2. Definition of Aperture Field Distributions Ea(x)
Ea1 = @(x) E0 * ones(size(x));                  % Uniform distribution
Ea2 = @(x) sqrt(1 - (2*x/a).^2);               % Circular taper distribution
Ea3 = @(x) 1 - (2*x/a).^2;                     % Parabolic taper distribution

% 3. Numerical Fourier Integration across Aperture [-a/2, a/2]
E1 = arrayfun(@(th) exp(-1i*k*r) * integral(@(x) Ea1(x) .* exp(-1i*k*x*sin(th)), -a/2, a/2), theta);
E2 = arrayfun(@(th) exp(-1i*k*r) * integral(@(x) Ea2(x) .* exp(-1i*k*x*sin(th)), -a/2, a/2), theta);
E3 = arrayfun(@(th) exp(-1i*k*r) * integral(@(x) Ea3(x) .* exp(-1i*k*x*sin(th)), -a/2, a/2), theta);

% Normalization to peak values
E1n = abs(E1) / max(abs(E1));
E2n = abs(E2) / max(abs(E2));
E3n = abs(E3) / max(abs(E3));

% 4. Plot 1: Linear Normalized Patterns
figure('Color', 'w', 'Name', 'Aperture Antenna Patterns (Linear)');
plot(rad2deg(theta), E1n, 'b', 'LineWidth', 2); hold on;
plot(rad2deg(theta), E2n, 'r', 'LineWidth', 2);
plot(rad2deg(theta), E3n, 'g', 'LineWidth', 2);
grid on;
xlabel('\theta (degrees)');
ylabel('|E(\theta)| (normalized)');
title('Radiation Patterns for Different Aperture Distributions');
legend('Uniform: E_a = E_0', ...
       'Circular Taper: E_a = \sqrt{1-(2x/a)^2}', ...
       'Parabolic Taper: E_a = 1-(2x/a)^2', ...
       'Location', 'best');

% 5. Plot 2: Logarithmic Scale Patterns (dB)
figure('Color', 'w', 'Name', 'Aperture Antenna Patterns (dB)');
plot(rad2deg(theta), 20*log10(E1n), 'b', 'LineWidth', 2); hold on;
plot(rad2deg(theta), 20*log10(E2n), 'r', 'LineWidth', 2);
plot(rad2deg(theta), 20*log10(E3n), 'g', 'LineWidth', 2);
grid on;
ylim([-60 0]);
xlabel('\theta (degrees)');
ylabel('E(\theta) [dB]');
title('Radiation Patterns in dB');
legend('Uniform: E_a = E_0', ...
       'Circular Taper: E_a = \sqrt{1-(2x/a)^2}', ...
       'Parabolic Taper: E_a = 1-(2x/a)^2', ...
       'Location', 'best');