clear all; close all; clc;

% 1. User Inputs and Setup
E0 = input('Insert the value of the module of the electric field: ');
f_GHz = input('Insert the value of frequency in GHz: ');

f = f_GHz * 1e9;
c = 3e8;
lambda = c / f;

a = 10 * lambda;
r = 100 * lambda;
k = 2 * pi / lambda;

theta = linspace(0, pi/2, 1000);
theta_deg = rad2deg(theta);

% 2. Aperture Field Distributions
Ea1 = @(x) E0 * ones(size(x));
Ea2 = @(x) sqrt(1 - (2*x/a).^2);
Ea3 = @(x) 1 - (2*x/a).^2;
Ea4 = @(x) cos(pi*x/a);
Ea5 = @(x) tripuls(x, a);
Ea6 = @(x) 1 + cos((2*pi*x)/a);

% 3. Numerical Integration
E1 = arrayfun(@(th) exp(-1i*k*r) * integral(@(x) Ea1(x) .* exp(-1i*k*x*sin(th)), -a/2, a/2), theta);
E2 = arrayfun(@(th) exp(-1i*k*r) * integral(@(x) Ea2(x) .* exp(-1i*k*x*sin(th)), -a/2, a/2), theta);
E3 = arrayfun(@(th) exp(-1i*k*r) * integral(@(x) Ea3(x) .* exp(-1i*k*x*sin(th)), -a/2, a/2), theta);
E4 = arrayfun(@(th) exp(-1i*k*r) * integral(@(x) Ea4(x) .* exp(-1i*k*x*sin(th)), -a/2, a/2), theta);
E5 = arrayfun(@(th) exp(-1i*k*r) * integral(@(x) Ea5(x) .* exp(-1i*k*x*sin(th)), -a/2, a/2), theta);
E6 = arrayfun(@(th) exp(-1i*k*r) * integral(@(x) Ea6(x) .* exp(-1i*k*x*sin(th)), -a/2, a/2), theta);

% Normalization
E1n = abs(E1) / max(abs(E1));
E2n = abs(E2) / max(abs(E2));
E3n = abs(E3) / max(abs(E3));
E4n = abs(E4) / max(abs(E4));
E5n = abs(E5) / max(abs(E5));
E6n = abs(E6) / max(abs(E6));

All_En = [E1n; E2n; E3n; E4n; E5n; E6n];

% 4. Parameter Extraction (HPBW, FNBW, SLL)
hpbw_values = zeros(1, 6);
fnbw_values = zeros(1, 6);
sll_db_values = zeros(1, 6);
idx_sll_array = zeros(1, 6);
idx_null_array = zeros(1, 6);

for i = 1:6
    % HPBW Computation
    idx_hpbw = find(All_En(i, :) <= 1/sqrt(2), 1, 'first');
    if ~isempty(idx_hpbw)
        hpbw_values(i) = 2 * theta_deg(idx_hpbw);
    else
        hpbw_values(i) = NaN;
    end
    
    % FNBW Computation
    [~, locs_min] = findpeaks(-All_En(i, :));
    if ~isempty(locs_min)
        idx_null = locs_min(1);
        fnbw_values(i) = 2 * theta_deg(idx_null);
        idx_null_array(i) = idx_null;
    else
        [~, idx_null] = min(All_En(i, 1:end-1));
        fnbw_values(i) = 2 * theta_deg(idx_null);
        idx_null_array(i) = idx_null;
    end
    
    % SLL Computation
    [~, locs_max] = findpeaks(All_En(i, idx_null:end));
    if ~isempty(locs_max)
        idx_sll = idx_null + locs_max(1) - 1;
        sll_db_values(i) = 20 * log10(All_En(i, idx_sll));
        idx_sll_array(i) = idx_sll;
    else
        sll_db_values(i) = -Inf;
    end
end

nomi = {'Uniform', 'Elliptic', 'Parabolic', 'Cosine', 'Triangular', 'Raised Cosine'};
colori = {'b', 'r', 'g', 'c', 'm', 'k'};

% 5. Linear Subplots
figure('Color', 'w', 'Name', 'Linear Aperture Antenna Patterns (No Steering)');
for i = 1:6
    subplot(3, 2, i);
    plot(theta_deg, All_En(i, :), colori{i}, 'LineWidth', 1.5); grid on; hold on;
    if idx_null_array(i) > 0
        plot(theta_deg(idx_null_array(i)), All_En(i, idx_null_array(i)), 'rx', 'MarkerSize', 8, 'LineWidth', 2);
    end
    if idx_sll_array(i) > 0
        plot(theta_deg(idx_sll_array(i)), All_En(i, idx_sll_array(i)), 'ro', 'MarkerSize', 6, 'LineWidth', 2);
    end
    title({nomi{i}, sprintf('HPBW = %.2f deg | FNBW = %.2f deg', hpbw_values(i), fnbw_values(i)), ...
           sprintf('SLL = %.2f dB', sll_db_values(i))}, 'FontSize', 8);
    if mod(i, 2) ~= 0, ylabel('|E|_{norm}'); end
    if i >= 5, xlabel('\theta (degrees)'); end
end

% 6. dB Subplots
figure('Color', 'w', 'Name', 'Aperture Antenna Patterns in dB');
for i = 1:6
    subplot(3, 2, i);
    plot(theta_deg, 20*log10(All_En(i, :)), colori{i}, 'LineWidth', 1.5); grid on; hold on;
    ylim([-60 0]);
    yline(-3, '--', '-3 dB', 'Color', [0.5 0.5 0.5], 'LabelHorizontalAlignment', 'right');
    if idx_sll_array(i) > 0 && sll_db_values(i) > -60
        yline(sll_db_values(i), 'r--', sprintf('SLL: %.1f dB', sll_db_values(i)), 'LabelHorizontalAlignment', 'left');
        plot(theta_deg(idx_sll_array(i)), sll_db_values(i), 'ro', 'MarkerSize', 6, 'LineWidth', 1.5);
    end
    title({nomi{i}, sprintf('HPBW = %.2f deg | FNBW = %.2f deg', hpbw_values(i), fnbw_values(i))}, 'FontSize', 8);
    if mod(i, 2) ~= 0, ylabel('E [dB]'); end
    if i >= 5, xlabel('\theta (degrees)'); end
end