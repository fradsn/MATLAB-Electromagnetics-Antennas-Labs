clear all; close all; clc;

% 1. Initialization and Parameter Definition
fr = input('Enter operating frequency in GHz: ');
f = fr * 1e9;
c = 3e8;
eta = 120 * pi;
I0 = 1;
lambda = c / f;
dz = lambda / 100;

% Angle vector setup for 2D evaluation
theta = linspace(0, 2*pi, 1000);

% Analytical electric field pattern function
const = @(th) ((eta * I0 * dz) .* sin(th)) / (2 * lambda);
pattern_E = abs(const(theta));

% 2. 2D Cartesian Representation (Rectangular Pattern)
figure('Color', 'w', 'Name', 'Rectangular Pattern');
plot(rad2deg(theta), pattern_E, 'b', 'LineWidth', 2);
grid on;
xlabel('\theta (degrees)');
ylabel('|F(\theta)|');
title(['Rectangular Pattern - f: ', num2str(f/1e6), ' MHz']);
set(gca, 'XTick', 0:90:360);
xlim([0 360]);

% 3. Principal Planes Analysis (E-Plane and H-Plane)
% E-Plane (Elevation Cut)
figure('Color', 'w', 'Name', 'Polar Pattern E-Plane');
polarplot(theta, pattern_E, 'b', 'LineWidth', 1.5);
title(['Polar Pattern (E-Plane) - f: ', num2str(f/1e6), ' MHz']);

% H-Plane (Azimuthal Cut at theta = pi/2)
figure('Color', 'w', 'Name', 'Polar Pattern H-Plane');
phi = linspace(0, 2*pi, 1000);
pattern_H = abs(const(pi/2)) * ones(size(phi));
polarplot(phi, pattern_H, 'r', 'LineWidth', 1.5);
title(['Polar Pattern (H-Plane) - f: ', num2str(f/1e6), ' MHz']);

% 4. Three-Dimensional Radiation Solid Reconstruction
theta_3d = linspace(0, 2*pi, 100);
phi_3d = linspace(0, 2*pi, 100);
[T, P] = meshgrid(theta_3d, phi_3d);

% Compute radius matrix R
R = abs(const(T));

% Convert spherical coordinates to Cartesian XYZ
X = R .* sin(T) .* cos(P);
Y = R .* sin(T) .* sin(P);
Z = R .* cos(T);

% Render 3D Surface Solid
figure('Color', 'w', 'Name', '3D Radiation Pattern (Elementary Dipole)');
mesh(X, Y, Z);
colormap(jet); colorbar;
axis equal; grid on; view(135, 30);
xlabel('X'); ylabel('Y'); zlabel('Z');
title(['3D Radiation Pattern (f: ', num2str(f/1e6), ' MHz)']);