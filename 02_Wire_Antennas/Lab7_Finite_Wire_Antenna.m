clear all; close all; clc;

% 1. Initialization and Electrical Parameters
fr = input('Enter operating frequency in GHz: ');
f = fr * 1e9;
lun = input('Enter total length as a multiple of lambda: ');

c = 3e8;
eta = 120 * pi;
I0 = 1;

theta = linspace(0, 2*pi, 1000);
lambda = c / f;
l = lambda * lun / 2;      % Half-length l = L/2
k = 2 * pi / lambda;

% 2. Analytical Formulation and Singularity Handling (L'Hopital rule at th = 0, pi)
h = @(th) 2 * (cos(k*l*cos(th)) - cos(k*l)) ./ (k .* (sin(th).^2));

% Arrayfun check to avoid 0/0 division on the antenna axis
h_safe = @(th) arrayfun(@(t) (abs(sin(t)) < 1e-6) * (k*l^2 / 2) + ...
                             (abs(sin(t)) >= 1e-6) * h(t), th);

const = @(th) (eta * I0 * h_safe(th) .* sin(th)) / (2 * lambda);
pattern_E = abs(const(theta));

% Normalization to peak value
pattern_E = pattern_E / max(pattern_E);

% 3. Normalized Cartesian Pattern
figure('Color', 'w', 'Name', 'Rectangular Pattern');
plot(rad2deg(theta), pattern_E, 'LineWidth', 2, 'Color', 'b');
grid on;
title('Rectangular Pattern (Normalized)');
xlabel('\theta (degrees)');
ylabel('|F(\theta)|');
set(gca, 'XTick', 0:90:360);
xlim([0 360]);

% 4. Principal Cuts Evaluation (E-Plane and H-Plane)
% E-Plane (Elevation Cut)
figure('Color', 'w', 'Name', 'Polar Pattern E-Plane');
polarplot(theta, pattern_E, 'b', 'LineWidth', 1.5);
title('Polar Pattern (E-Plane, Normalized)');

% H-Plane (Azimuthal Cut at theta = pi/2)
figure('Color', 'w', 'Name', 'Polar Pattern H-Plane');
phi = linspace(0, 2*pi, 1000);
val_H = abs(const(pi/2));
pattern_H = (val_H / max(abs(const(theta)))) * ones(size(phi));
polarplot(phi, pattern_H, 'r', 'LineWidth', 1.5);
title('Polar Pattern (H-Plane)');

% 5. 3D Radiation Solid Reconstruction
theta_3d = linspace(0, 2*pi, 100);
phi_3d = linspace(0, 2*pi, 100);
[T, P] = meshgrid(theta_3d, phi_3d);

% Compute local radius R and normalize across 3D matrix
R = abs(const(T));
R = R / max(R(:));

% Coordinate transformation to XYZ
X = R .* sin(T) .* cos(P);
Y = R .* sin(T) .* sin(P);
Z = R .* cos(T);

figure('Color', 'w', 'Name', '3D Radiation Pattern');
mesh(X, Y, Z);
colormap(jet); colorbar;
axis equal; grid on;
xlabel('X'); ylabel('Y'); zlabel('Z');
title(['3D Radiation Pattern (Normalized, L = ', num2str(lun), '\lambda)']);
view(135, 30);