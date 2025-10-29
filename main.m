% NAME: Elias Chokeir
% CLASS: math538
% PROFESSOR: Dr. Richard Carretero
% ASSIGNMENT: HW_07
% REDID: 825004915

% main.m

clear; close all; clc;

% generating mandelbrot set (fig 4.10)
disp('generating mandelbrot set (fig 4.10)');
mandelbrot(-1.5, 0.6, -1.0, 1.0, 50, 'fig 4.10 The Mandelbrot Set');

% generating julia set (a) c = -0.17 + 0.78i
disp('generating julia set (a) c = -0.17 + 0.78i');
julia(-1.5, 1.5, -1.5, 1.5, -0.17 + 0.78i, 50, 'fig 4.11 The Julia Set (a)');

% generating julia set (b) (zoom)
disp('generating julia set (b) (zoom)');
julia(-0.19, 0.01, 0.89, 1.09, -0.17 + 0.78i, 50, 'fig 4.11 The Julia Set (b)');

% generating julia set (c) c = 0.38 + 0.32i
disp('generating julia set (c) c = 0.38 + 0.32i');
julia(-1.3, 1.3, -1.3, 1.3, 0.38 + 0.32i, 50, 'fig 4.11 The Julia Set (c)');

% generating julia set (d) c = 0.32 + 0.043i
disp('generating julia set (d) c = 0.32 + 0.043i');
julia(-1.3, 1.3, -1.3, 1.3, 0.32 + 0.043i, 50, 'fig 4.11 The Julia Set (d)');

% generating henon attractor points
disp('generating henon attractor points...');
henon_attractor_points = henon(50000, 1000, 1.4, 0.3); % N_iterations, N_transient, a, b

% display scatter plot of henon attractor points
figure;
plot(henon_attractor_points(:,1), henon_attractor_points(:,2), '.', 'MarkerSize', 1);
title('Hénon Attractor Generated');
xlabel('x');
ylabel('y');
grid on;
axis equal;

% computing box counting dim for henon attractor (fig 4.16)
disp('computing box-counting dimension for henon attractor (fig 4.16)...');
box_counting_dim(henon_attractor_points);

% computing correlation dim for henon attractor
disp('computing correlation dimension for henon attractor');
correlation_dim(henon_attractor_points);


disp('all done ;)');
