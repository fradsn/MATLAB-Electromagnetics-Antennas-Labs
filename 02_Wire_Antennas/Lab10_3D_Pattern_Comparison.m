clear all; close all; clc;

% 1. Initialization and Grid Setup
theta = linspace(0, pi, 51);
phi = linspace(0, 2*pi, 101);

f_GHz = input('Insert frequency in GHz: ');
f = f_GHz * 1e9;
c = 3e8;

lambda = c / f;
deZ = lambda / 100;

% 2. Shape Factor Definition
% --- Case 1: Ideal Isotropic Antenna (Sphere) ---
h_fun = @(th, ph) (deZ^2);

% --- Case 2: Infinitesimal Hertzian Dipole (Donut / Toroid) ---
% Uncomment the line below to plot the Hertzian Dipole instead:
% h_fun = @(th, ph) (deZ^2 * (sin(th).^2));

% 3. Spherical to Cartesian Coordinate Mapping
[T, P] = meshgrid(theta, phi);

% Evaluate radial characteristic function
R = h_fun(T, P);

X = R .* sin(T) .* cos(P);
Y = R .* sin(T) .* sin(P);
Z = R .* cos(T);

% 4. 3D Surface Rendering
figure('Color', 'w', 'Name', '3D Radiation Pattern Comparison');
mesh(X, Y, Z);
colormap(jet); colorbar;

axis equal; grid on;
xlabel('X'); ylabel('Y'); zlabel('Z');
title('3D Radiation Solid Characteristic h(\theta, \phi)');
view(135, 30);