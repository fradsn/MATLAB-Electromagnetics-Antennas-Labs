% Section 5: Oblique Incidence, Fresnel Coefficients, and Brewster's Angle
clear all; close all; clc;

% 1. Definition of Fundamental Constants
mu0 = 4*pi*10^(-7);
eps0 = 8.854*10^(-12);
c = 3e8;

% 2. User Inputs
E0 = input('Insert the amplitude of the incident electric field: ');
eps1r = input('Insert the relative dielectric constant of medium 1: ');
eps2r = input('Insert the relative dielectric constant of medium 2: ');
mu1r = input('Insert the relative permeability of medium 1: ');
mu2r = input('Insert the relative permeability of medium 2: ');
f_MHz = input('Insert the frequency in MHz: ');
teta_i_deg = input('Insert the incidence angle in degrees: ');

% Parameter Conversion
f = f_MHz * 1e6;
w = 2*pi*f;
teta_i = (pi/180) * teta_i_deg;

eps1 = eps1r * eps0;
eps2 = eps2r * eps0;
mu1 = mu1r * mu0;
mu2 = mu2r * mu0;

eta1 = sqrt(mu1/eps1);
eta2 = sqrt(mu2/eps2);

k1 = w*sqrt(eps1*mu1);
k2 = w*sqrt(eps2*mu2);

% 3. Snell's Law and Transmission Angle
teta_t = asin((k1 * sin(teta_i)) / k2);

% 4. Parallel Polarization (TM)
reflec_coeff_par = (-eta1*cos(teta_i) + eta2*cos(teta_t)) / (eta1*cos(teta_i) + eta2*cos(teta_t));
transm_coeff_par = (2*eta2*cos(teta_i)) / (eta1*cos(teta_i) + eta2*cos(teta_t));

% Brewster's Angle Calculation
n = sqrt(eps2/eps1);
brewster_angle = asin(n / sqrt(n^2 + 1));

% 5. Perpendicular Polarization (TE)
reflec_coeff_perp = (eta2*cos(teta_i) - eta1*cos(teta_t)) / (eta2*cos(teta_i) + eta1*cos(teta_t));
transm_coeff_perp = (2*eta2*cos(teta_i)) / (eta2*cos(teta_i) + eta1*cos(teta_t));

% Console Output
disp(' ');
disp('--- PART 1: Analytical Results ---');
disp(['Refraction / Transmission angle: ', num2str(teta_t*180/pi), ' degrees']);
disp(['Brewster angle:                  ', num2str(brewster_angle*180/pi), ' degrees']);
disp(['[TM] Parallel Reflection Coeff:   ', num2str(reflec_coeff_par)]);
disp(['[TM] Parallel Transmission Coeff: ', num2str(transm_coeff_par)]);
disp(['[TE] Perpendicular Reflec Coeff:  ', num2str(reflec_coeff_perp)]);
disp(['[TE] Perpendicular Transm Coeff:  ', num2str(transm_coeff_perp)]);

% 6. PART 2: 1D Field Decomposition along z-axis (Parallel Polarization)
lambda1 = 2*pi/k1;
z = linspace(0, 4*lambda1, 1000);

ki = [k1*sin(teta_i); 0; k1*cos(teta_i)];
kt = [k2*sin(teta_t); 0; k2*cos(teta_t)];

r = [zeros(1, length(z)); zeros(1, length(z)); z];

kdotr_i = ki' * r;
kdotr_t = kt' * r;

Ei0 = E0 * [cos(teta_i); 0; -sin(teta_i)];
Hi0 = (E0/eta1) * [0; 1; 0];

Et0 = transm_coeff_par * E0 * [cos(teta_t); 0; -sin(teta_t)];
Ht0 = (transm_coeff_par * E0 / eta2) * [0; 1; 0];

Ei_par = Ei0 * exp(-1i*kdotr_i);
Hi_par = Hi0 * exp(-1i*kdotr_i);
Et_par = Et0 * exp(-1i*kdotr_t);
Ht_par = Ht0 * exp(-1i*kdotr_t);

t_instant = 0;
ei_par = real(Ei_par * exp(1i*w*t_instant));
hi_par = real(Hi_par * exp(1i*w*t_instant));
et_par = real(Et_par * exp(1i*w*t_instant));
ht_par = real(Ht_par * exp(1i*w*t_instant));

% Plot 1D Parallel Incident Fields
figure('Name', 'Incident Fields (Parallel Polarization)', 'Color', 'w');
subplot(3,2,1); plot(z, ei_par(1,:)); title('E_{i,x}'); grid on;
subplot(3,2,2); plot(z, hi_par(1,:)); title('H_{i,x}'); grid on;
subplot(3,2,3); plot(z, ei_par(2,:)); title('E_{i,y}'); grid on;
subplot(3,2,4); plot(z, hi_par(2,:)); title('H_{i,y}'); grid on;
subplot(3,2,5); plot(z, ei_par(3,:)); title('E_{i,z}'); grid on;
subplot(3,2,6); plot(z, hi_par(3,:)); title('H_{i,z}'); grid on;

% 7. 2D Spatial Mapping and Wavefronts (Parallel Polarization)
x_grid = linspace(-1, 1, 500);
zi_grid = linspace(-1, 0, 500); % Medium 1 (Air)
zt_grid = linspace(0, 1, 500);  % Medium 2 (Ground)

kx_i = k1*sin(teta_i); kz_i = k1*cos(teta_i);
kx_t = k2*sin(teta_t); kz_t = k2*cos(teta_t);

[Kz_zi, Kx_xi] = meshgrid(kz_i*zi_grid, kx_i*x_grid);
[Kz_zt, Kx_xt] = meshgrid(kz_t*zt_grid, kx_t*x_grid);

exp_jK_i = exp(-1i*Kx_xi) .* exp(-1i*Kz_zi);
exp_jK_t = exp(-1i*Kx_xt) .* exp(-1i*Kz_zt);

Ex_i_2D = real(Ei0(1) * exp_jK_i * exp(1i*w*t_instant));
Ex_t_2D = real(Et0(1) * exp_jK_t * exp(1i*w*t_instant));

figure('Name', '2D Spatial Map Ex-component (Parallel)', 'Color', 'w');
surf(zi_grid, x_grid, Ex_i_2D, 'LineStyle', 'none'); hold on;
surf(zt_grid, x_grid, Ex_t_2D, 'LineStyle', 'none');
view(2); colormap(jet); colorbar;
xlabel('z [m]'); ylabel('x [m]');
title('2D Spatial Distribution of E_x Component [V/m]');
plot([0 0], [-1 1], 'k', 'LineWidth', 2); % Interface line