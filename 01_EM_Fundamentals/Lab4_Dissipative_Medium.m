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
sigma = input('Insert sigma: ');

% Parameter Conversion
f = f_MHz * 1e6;
w = 2*pi*f;

eps1 = eps1r * eps0;
eps2 = eps2r * eps0;
mu1 = mu1r * mu0;
mu2 = mu2r * mu0;

% 3. Intrinsic Impedances and Complex Propagation Constants
eta1 = sqrt(mu1/eps1);
eta2 = sqrt((1i*w*mu2)/(sigma + 1i*w*eps2));

gamma = (eta2 - eta1) / (eta2 + eta1);
tau = (2*eta2) / (eta2 + eta1);

k1 = w*sqrt(eps1*mu1);
k2 = w*sqrt((eps2 + sigma/(1i*w))*mu2);

% Correct physical choice for complex wave vector sign
if imag(k2) > 0
    k2 = -k2;
end

alpha = -imag(k2);
beta2 = abs(real(k2));

% 4. Spatial and Temporal Discretization
lambda1 = 2*pi/k1;
lambda2 = 2*pi/beta2;

dz1 = lambda1/40;
dz2 = lambda2/40;

z_max1 = 4*lambda1;
z_max2 = 7*lambda2;

z1 = -z_max1:dz1:0;     % Medium 1 domain (z < 0)
z2 = 0:dz2:z_max2;       % Medium 2 domain (z > 0)

T = 1/f;
t_max = 4*T;
dt = T/40;
time = 0:dt:t_max;

% 5. Real Instantaneous Field Expressions
Ei = @(z,t) real(E0 * exp(1i*(w*t - k1*z)));
Er = @(z,t) real(E0 * gamma * exp(1i*(w*t + k1*z)));
Et = @(z,t) real(E0 * tau * exp(1i*(w*t - k2*z)));

% Format parameters text for graph display
str_info = {
    ['\Gamma = ', num2str(abs(gamma), '%.3f')], ...
    ['\tau = ', num2str(abs(tau), '%.3f')], ...
    ['\alpha = ', num2str(alpha, '%.3f'), ' Np/m']
};

% 6. Real-Time Wave Propagation Animation
figure('Name', 'Propagation in Dissipative Medium', 'Color', 'w');

for ti = time
    e_i = Ei(z1, ti);
    e_r = Er(z1, ti);
    e_t = Et(z2, ti);
    e_tot = e_i + e_r;
    
    plot(z1, e_i, 'g', 'LineWidth', 1.5); hold on;
    plot(z1, e_r, 'r', 'LineWidth', 1.5);
    plot(z2, e_t, 'b', 'LineWidth', 1.5);
    plot(z1, e_tot, 'm--', 'LineWidth', 1.5);
    
    % Boundary Line
    plot([0 0], [-E0*1.5 E0*1.5], 'k-', 'LineWidth', 1.5);
    text(0, E0*1.3, ' Interface');
    
    % Parameter Box inside Medium 2
    x_text = z_max2 * 0.6;
    y_text = -E0 * 1.3;
    text(x_text, y_text, str_info, 'FontSize', 11, 'BackgroundColor', 'w', 'EdgeColor', 'k');
    
    xlabel('Position z [m]');
    ylabel('Amplitude E [V/m]');
    title('Wave Attenuation in Lossy Medium');
    legend('Incident', 'Reflected', 'Transmitted', 'Total (Medium 1)', 'Location', 'northeast');
    grid on;
    axis([-z_max1 z_max2 -E0*1.5 E0*1.5]);
    
    drawnow;
    hold off;
end

% 7. Console Summary Reports
disp(' ');
disp('================ Analysis Output ================');
disp(['Ei(0,0): ', num2str(Ei(0,0)), ' V/m']);
disp(['Er(0,0): ', num2str(Er(0,0)), ' V/m']);
disp(['Et(0,0): ', num2str(Et(0,0)), ' V/m']);
disp(['Gamma:   ', num2str(gamma)]);
disp(['Tau:     ', num2str(tau)]);
disp(['Alpha:   ', num2str(alpha), ' Np/m']);
disp('=================================================');