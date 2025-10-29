% NAME: Elias Chokeir
% CLASS: math538
% PROFESSOR: Dr. Richard Carretero
% ASSIGNMENT: HW_07
% REDID: 825004915

% box_counting_dim.m

function box_counting_dim(points_data)
    % box_counting_dim Computes and plots the box-counting dimension for a 2D set of points.
    %   points_data: A Nx2 matrix where N is the number of points,
    %                and each row is [x_i, y_i].

    if size(points_data, 2) ~= 2
        error('Input points_data must be an Nx2 matrix.');
    end

    % 1. determine the bounding box of the attractor
    min_x = min(points_data(:,1));
    max_x = max(points_data(:,1));
    min_y = min(points_data(:,2));
    max_y = max(points_data(:,2));

    range_x = max_x - min_x;
    range_y = max_y - min_y;

    % use the larger of the two ranges to define the square grid for covering
    % this ensures epsilon applies uniformly to the covering space.
    max_range = max(range_x, range_y);

    % 2. define a range of epsilon values (box sizes)
    num_eps_steps = 10;
    eps_start = max_range / 4;
    eps_end = max_range / (2^(num_eps_steps+1));
    
    eps_values = logspace(log10(eps_end), log10(eps_start), num_eps_steps);
    eps_values = sort(eps_values, 'descend');

    log2_N_eps = zeros(1, num_eps_steps);
    log2_inv_eps = zeros(1, num_eps_steps);

    % 3. implement box counting for each epsilon
    for k = 1:num_eps_steps
        epsilon = eps_values(k);

        grid_min_x = floor(min_x / epsilon) * epsilon;
        grid_max_x = ceil(max_x / epsilon) * epsilon;
        grid_min_y = floor(min_y / epsilon) * epsilon;
        grid_max_y = ceil(max_y / epsilon) * epsilon;
        
        num_boxes_x = ceil((grid_max_x - grid_min_x) / epsilon);
        num_boxes_y = ceil((grid_max_y - grid_min_y) / epsilon);
        
        occupied_boxes = zeros(num_boxes_y, num_boxes_x);

        % iterate through each point and mark the box it falls into
        for i = 1:size(points_data, 1)
            px = points_data(i, 1);
            py = points_data(i, 2);

            % determine which box the point (px, py) falls into
            box_idx_x = floor((px - grid_min_x) / epsilon) + 1;
            box_idx_y = floor((py - grid_min_y) / epsilon) + 1;
            
            % ensure indices are within bounds
            box_idx_x = max(1, min(box_idx_x, num_boxes_x));
            box_idx_y = max(1, min(box_idx_y, num_boxes_y));

            occupied_boxes(box_idx_y, box_idx_x) = 1;
        end

        % count the number of occupied boxes for this epsilon
        N_eps = sum(occupied_boxes(:));

        % 4. calculate log-log values
        log2_N_eps(k) = log2(N_eps);
        log2_inv_eps(k) = log2(1 / epsilon);
    end

    % 5. plot the results (fig 4.16 style)
    figure;
    
    % plot the scatter points
    plot(log2_inv_eps, log2_N_eps, 'd-', 'MarkerFaceColor', [0.7 0.7 0.7], 'MarkerEdgeColor', 'k');
    hold on;
    grid on;
    
    % 6. fit a line (linear regression)
    valid_indices = find(log2_N_eps > -inf);
    if isempty(valid_indices)
        warning('no valid box counts to fit a line.');
        return;
    end
    
    x_fit = log2_inv_eps(valid_indices);
    y_fit = log2_N_eps(valid_indices);
    
    coeffs = polyfit(x_fit, y_fit, 1);
    dimension = coeffs(1);
    
    plot(x_fit, polyval(coeffs, x_fit), 'k--', 'LineWidth', 1);
    
    % labels and title
    xlabel('log_2(1/\epsilon)');
    ylabel('log_2(N(\epsilon))');
    title_str = sprintf('Box-counting dimension of Hénon attractor (D_B \\approx %.2f)', dimension);
    title(title_str, 'Interpreter', 'tex');
    
    xlim([0 8]);
    ylim([6 14]);
    
    xticks(0:2:8);
    yticks(6:2:14);
    
    hold off;

    % 7. display dimension
    fprintf('Calculated Box-Counting Dimension (D_B) for Hénon Attractor: %.3f\n', dimension);

end
