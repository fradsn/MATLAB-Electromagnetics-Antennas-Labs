clear all; close all; clc;

% 1. Parameters Definition and Inputs
fr = input('Insert frequency in GHz: ');
f = fr * 1e9;
c = 3e8;
eta = 120 * pi;

I0 = input('Insert current I0: ');
n = input('Insert the value of n to calculate r as n*lambda: ');

lambda = c / f;
r = n * lambda;
k = 2 * pi / lambda;

% Length steps (l = L/2): 0.25, 0.5, 0.75, 1.0 lambda
l_vals = [0.25, 0.5, 0.75, 1.0];
labels = {'l = \lambda/4', 'l = \lambda/2', 'l = 3/4\lambda', 'l = \lambda'};

theta = linspace(0, pi, 1000);

% 2. Iterative Calculation of Radiation Integral and Maximum Directivity
fprintf('\n--- Directivity Analysis Results ---\n');

for i = 1:length(l_vals)
    l = l_vals(i);
    
    % Safe shape factor definition with L'Hopital rule at th = 0, pi
    h_fun = @(th) arrayfun(@(t) (abs(sin(t)) < 1e-6) * (k*l / 2) + ...
                                 (abs(sin(t)) >= 1e-6) * (2*(cos(k*l*cos(t)) - cos(k*l)) / (k*sin(t)^2)), th);
    
    % Far-zone electric field magnitude
    E_l = @(th) abs(1i * eta * (I0 / (2 * lambda * r)) * exp(-1i * k * r) .* sin(th) .* h_fun(th));
    
    % Time-average power density (Poynting vector magnitude)
    S_l = @(th) (1/2) * (E_l(th).^2) / eta;
    
    S_vals = S_l(theta);
    Sm = max(S_vals);
    
    % Radiated power integration over closed sphere
    P_rad = 2 * pi * integral(@(th) S_l(th) * r^2 .* sin(th), 0, pi, 'ArrayValued', true);
    
    % Maximum Directivity (linear and dBi)
    DM = (4 * pi * r^2 * Sm) / P_rad;
    
    fprintf('%s : D_M = %.4f (%.2f dBi)\n', labels{i}, DM, 10*log10(DM));
end