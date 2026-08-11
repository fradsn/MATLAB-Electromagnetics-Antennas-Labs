clear all; close all; clc;

% 1. Definition of Fundamental Constants
mu0 = 4*pi*10^(-7);
eps0 = 8.854*10^(-12);

% 2. User Inputs
E0 = input('Insert the amplitude of the incident electric field: ');
eps1r = input('Insert the relative dielectric constant of medium 1: ');
eps2r = input('Insert the relative dielectric constant of medium 2: ');
mu1r = input('Insert the permeability of medium 1: ');
mu2r = input('Insert the permeability of medium 2: ');
f_GHz = input('Insert the frequency in GHz: ');

% Parameter Conversion
eps1 = eps1r * eps0;
eps2 = eps2r * eps0;
mu1 = mu1r * mu0;
mu2 = mu2r * mu0;
f = f_GHz * 1e9;
w = 2*pi*f;

% 3. Intrinsic Impedances and Wavenumbers
eta1 = sqrt(mu1/eps1);
eta2 = sqrt(mu2/eps2);
k1 = w*sqrt(eps1*mu1);
k2 = w*sqrt(eps2*mu2);

% Fresnel Coefficients
gamma = (eta2 - eta1) / (eta2 + eta1);
tau = (2*eta2) / (eta2 + eta1);

% 4. Spatial and Temporal Grid Setup
lambda1 = 2*pi/k1;
lambda2 = 2*pi/k2;

dz1 = lambda1/40;
dz2 = lambda2/40;

z_max1 = 4*lambda1;
z_max2 = 4*lambda2;

z1 = -z_max1:dz1:0;     % Medium 1 domain (z < 0)
z2 = 0:dz2:z_max2;       % Medium 2 domain (z > 0)

T = 1/f;
t_max = 4*T;
dt = T/40;
time = 0:dt:t_max;

% 5. Real Instantaneous Wave Functions
Ei = @(z,t) E0 * cos(w*t - k1*z);
Er = @(z,t) E0 * gamma * cos(w*t + k1*z);
Et = @(z,t) E0 * tau * cos(w*t - k2*z);

% 6. Dynamic Animation Loop
figure('Name', 'Wave Propagation & Reflection Animation', 'Color', 'w');

for ti = time
    e_i = Ei(z1, ti);
    e_r = Er(z1, ti);
    e_t = Et(z2, ti);
    e_tot = e_i + e_r;
    
    plot(z1, e_i, 'g', 'LineWidth', 1.5); hold on;
    plot(z1, e_r, 'r', 'LineWidth', 1.5);
    plot(z2, e_t, 'b', 'LineWidth', 1.5);
    plot(z1, e_tot, 'm--', 'LineWidth', 1.5);
    
    % Draw interface line
    plot([0 0], [-E0*1.5 E0*1.5], 'k', 'LineWidth', 1.5);
    text(0, E0*1.4, ' Interface', 'HorizontalAlignment', 'left');
    
    xlabel('Position z [m]');
    ylabel('Amplitude E [V/m]');
    title('Real-time Wave Propagation across Interface');
    legend('Incident', 'Reflected', 'Transmitted', 'Total (Medium 1)', 'Location', 'northeast');
    grid on;
    axis([-z_max1 z_max2 -E0*1.5 E0*1.5]);
    
    drawnow;
    hold off;
end

% 7. Console Output
disp(' ');
disp('--- Field Values at z=0, t=0 ---');
disp(['Incident field Ei(0,0):    ', num2str(Ei(0,0)), ' V/m']);
disp(['Reflected field Er(0,0):   ', num2str(Er(0,0)), ' V/m']);
disp(['Transmitted field Et(0,0): ', num2str(Et(0,0)), ' V/m']);