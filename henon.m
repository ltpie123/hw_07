% NAME: Elias Chokeir
% CLASS: math538
% PROFESSOR: Dr. Richard Carretero
% ASSIGNMENT: HW_07
% REDID: 825004915

% henon.m

function attractor_points = henon(N_iterations, N_transient, a, b)
    % henon Generates points of the Hénon attractor.
    %   N_iterations: Total number of iterations.
    %   N_transient: Number of initial iterations to discard (to reach the attractor).
    %   a, b: Hénon map parameters.
    %   attractor_points: An Nx2 matrix of [x, y] coordinates on the attractor.

    % initialize points
    x = zeros(1, N_iterations);
    y = zeros(1, N_iterations);

    % starting point (can be arbitrary, as it will converge to attractor)
    x(1) = 0.1;
    y(1) = 0.1;

    % iterate the Hénon map
    for i = 1:N_iterations-1
        x(i+1) = y(i) + 1 - a * x(i)^2;
        y(i+1) = b * x(i);
    end

    % discard transient points and return the attractor points
    henon_points_x = x(N_transient+1:end);
    henon_points_y = y(N_transient+1:end);

    attractor_points = [henon_points_x', henon_points_y'];
end
