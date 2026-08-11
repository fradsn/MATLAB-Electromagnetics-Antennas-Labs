% Section 1: Scalar Potential and Gradient
clear all; close all; clc;

% 1. Symbolic definitions and gradient calculation
syms x y z

% Define scalar potential V(x,y,z) = 3*y*x^2 - y*z
V = 3*y*x^2 - y*z;

% Calculate partial derivatives
partial_derivative_of_V_x = diff(V, x);
partial_derivative_of_V_y = diff(V, y);
partial_derivative_of_V_z = diff(V, z);

% Construct the gradient vector field
gradient_of_V = [partial_derivative_of_V_x; 
                 partial_derivative_of_V_y; 
                 partial_derivative_of_V_z];

% Display results in command window
disp('Gradient Vector Field:');
disp(gradient_of_V);

% 2. Visualization on the z = 0 plane
[x_grid, y_grid] = meshgrid(-2:0.2:2, -2:0.2:2);
z_val = 0;

% Potential on z = 0 plane
V_z_zero = 3*(x_grid.^2).*y_grid - y_grid*z_val;

% Plot potential surface using surf
figure('Name', '3D Potential Surface at z=0');
surf(x_grid, y_grid, V_z_zero);
title('z=0');
xlabel('x');
ylabel('y');
zlabel('V');
grid on;

% Calculate gradient on meshgrid for vector plot
[grad_V_z_zero_x, grad_V_z_zero_y] = gradient(V_z_zero, 0.2, 0.2);

% Plot gradient field using quiver
figure('Name', 'Gradient Field Quiver Plot at z=0');
quiver(x_grid, y_grid, grad_V_z_zero_x, grad_V_z_zero_y);
title('Gradient Vector Field (z=0)');
xlabel('x');
ylabel('y');
grid on;
axis equal;