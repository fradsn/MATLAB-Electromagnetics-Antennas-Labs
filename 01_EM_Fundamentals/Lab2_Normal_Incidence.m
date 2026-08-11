% Section 2: Normal Incidence on an Interface Between Two Media
clear all; close all; clc;

% 1. Definition of Fundamental Constants
mu0 = 4*pi*10^(-7);
eps0 = 8.854*10^(-12);
eta0 = 120*pi;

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

% 4. Fresnel Reflection and Transmission Coefficients
gamma = (eta2 - eta1) / (eta2 + eta1);
tau = (2*eta2) / (eta2 + eta1);

% Amplitudes of Reflected and Transmitted Fields
E0r = gamma * E0;
E0t = tau * E0;

% Phasor Functions
Ei = @(z,t) E0 * exp(-1i*k1*z) .* exp(1i*w*t);
Er = @(z,t) E0r * exp(1i*k1*z) .* exp(1i*w*t);
Et = @(z,t) E0t * exp(-1i*k2*z) .* exp(1i*w*t);

% Instantaneous Real Fields
ei = @(z,t) real(Ei(z,t));
er = @(z,t) real(Er(z,t));
et = @(z,t) real(Et(z,t));

% 5. Evaluation at Interface (z = 0, t = 0) and Display Results
disp(' ');
disp('--- Results at Interface (z=0, t=0) ---');
disp(['Incident field  ei(0,0): ', num2str(ei(0,0))]);
disp(['Reflected field er(0,0): ', num2str(er(0,0))]);
disp(['Transmitted field et(0,0): ', num2str(et(0,0))]);
disp(['Reflection Coefficient (Gamma): ', num2str(gamma)]);
disp(['Transmission Coefficient (Tau): ', num2str(tau)]);