clear all; close all; clc;

% 1. User Inputs and Parameters Definition
fr = input('Insert frequency in GHz: ');
f = fr * 1e9;
c = 3e8;
eta = 120 * pi;

I0 = input('Insert current I0: ');
n = input('Insert distance r (proportional to lambda): ');

lambda = c / f;
deZ = lambda / 100;
k = 2 * pi / lambda;
r = n * lambda;

theta = linspace(0, 2*pi, 1000);
db_min = -40; % Floor threshold in dB

% Discrete heights evaluated (h = 0.25, 0.50, 0.75, 1.00 lambda)
h_vals = [0.25, 0.5, 0.75, 1.0] * lambda;

% 2. Field, Power, and Resistance Calculations for 4 Heights

% --- Height 1: h = 0.25 lambda ---
h1 = h_vals(1);
E1 = abs(1i * (eta * I0 * k * deZ) * exp(-1i * k * r) * 2 * cos(k * h1 * cos(theta)));
P1 = pi * eta * (abs(I0)^2 * deZ^2) / lambda^2 * ...
     (1/3 - (cos(2*k*h1) / (2*k*h1)^2) + (sin(2*k*h1) / (2*k*h1)^3));
Rr1 = (2 * P1) / abs(I0)^2;

% --- Height 2: h = 0.50 lambda ---
h2 = h_vals(2);
E2 = abs(1i * (eta * I0 * k * deZ) * exp(-1i * k * r) * 2 * cos(k * h2 * cos(theta)));
P2 = pi * eta * (abs(I0)^2 * deZ^2) / lambda^2 * ...
     (1/3 - (cos(2*k*h2) / (2*k*h2)^2) + (sin(2*k*h2) / (2*k*h2)^3));
Rr2 = (2 * P2) / abs(I0)^2;

% --- Height 3: h = 0.75 lambda ---
h3 = h_vals(3);
E3 = abs(1i * (eta * I0 * k * deZ) * exp(-1i * k * r) * 2 * cos(k * h3 * cos(theta)));
P3 = pi * eta * (abs(I0)^2 * deZ^2) / lambda^2 * ...
     (1/3 - (cos(2*k*h3) / (2*k*h3)^2) + (sin(2*k*h3) / (2*k*h3)^3));
Rr3 = (2 * P3) / abs(I0)^2;

% --- Height 4: h = 1.00 lambda ---
h4 = h_vals(4);
E4 = abs(1i * (eta * I0 * k * deZ) * exp(-1i * k * r) * 2 * cos(k * h4 * cos(theta)));
P4 = pi * eta * (abs(I0)^2 * deZ^2) / lambda^2 * ...
     (1/3 - (cos(2*k*h4) / (2*k*h4)^2) + (sin(2*k*h4) / (2*k*h4)^3));
Rr4 = (2 * P4) / abs(I0)^2;

% 3. Logarithmic dB Normalization
E1_dB = 20 * log10(E1 / max(E1));
E2_dB = 20 * log10(E2 / max(E2));
E3_dB = 20 * log10(E3 / max(E3));
E4_dB = 20 * log10(E4 / max(E4));

E1_dB = max(E1_dB, db_min);
E2_dB = max(E2_dB, db_min);
E3_dB = max(E3_dB, db_min);
E4_dB = max(E4_dB, db_min);

% Shifted for polar plotting range
E1_p = E1_dB - db_min;
E2_p = E2_dB - db_min;
E3_p = E3_dB - db_min;
E4_p = E4_dB - db_min;

% 4. Console Summary Output
fprintf('\n--- Results of the analysis ---\n');
fprintf('Wavelength: %.3f m\n', lambda);
fprintf('Distance r: %.3f m\n\n', r);
fprintf('h = 0.25L: P = %.6f W, Rr = %.4f Ohm\n', P1, Rr1);
fprintf('h = 0.50L: P = %.6f W, Rr = %.4f Ohm\n', P2, Rr2);
fprintf('h = 0.75L: P = %.6f W, Rr = %.4f Ohm\n', P3, Rr3);
fprintf('h = 1.00L: P = %.6f W, Rr = %.4f Ohm\n', P4, Rr4);

% 5. Polar Plot in dB
figure('Name', 'Polar Plot in dB', 'Color', 'w');
polarplot(theta, E1_p, 'b', 'LineWidth', 1.5); hold on;
polarplot(theta, E2_p, 'r', 'LineWidth', 1.5);
polarplot(theta, E3_p, 'g', 'LineWidth', 1.5);
polarplot(theta, E4_p, 'm', 'LineWidth', 1.5);

title(['Radiation Trend (dB) - r = ', num2str(r), ' m']);
legend('h = 0.25\lambda', 'h = 0.50\lambda', 'h = 0.75\lambda', 'h = 1.00\lambda', ...
       'Location', 'southeast');
grid on;

% 6. Cartesian Plot in dB
figure('Name', 'Cartesian Plot in dB', 'Color', 'w');
plot(theta, E1_dB, 'b', 'LineWidth', 2); hold on;
plot(theta, E2_dB, 'r', 'LineWidth', 2);
plot(theta, E3_dB, 'g', 'LineWidth', 2);
plot(theta, E4_dB, 'm', 'LineWidth', 2);

title('Trend of the E field on a logarithmic scale (dB)');
xlabel('\theta (rad)');
ylabel('|E|_{norm} (dB)');
set(gca, 'XTick', [0 pi/2 pi 3*pi/2 2*pi]);
set(gca, 'XTickLabel', {'0', '\pi/2', '\pi', '3\pi/2', '2\pi'});
xlim([0 2*pi]);
ylim([db_min 5]);
legend('h = 0.25\lambda', 'h = 0.50\lambda', 'h = 0.75\lambda', 'h = 1.00\lambda');
grid on;