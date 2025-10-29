% NAME: Elias Chokeir
% CLASS: math538
% PROFESSOR: Dr. Richard Carretero
% ASSIGNMENT: HW_07
% REDID: 825004915

% correlation_dim.m

function correlation_dim(points_data)
    % correlation_dim Computes and plots the correlation dimension for a 2D set of points.
    %   points_data: A Nx2 matrix where N is the number of points,
    %                and each row is [x_i, y_i].

    if size(points_data, 2) ~= 2
        error('Input points_data must be an Nx2 matrix.');
    end

    N = size(points_data, 1);
    
    % if N is too large, calculating all pairwise distances can be very slow (N^2 operation)
    % for demonstration, we will use a subset of points if N is excessively large
    max_points_for_dist = 5000; % limit for pairwise distance calculation to prevent crashes
    if N > max_points_for_dist
        warning('Number of points (%d) is large for pairwise distance calculation. Using a random subset of %d points.', N, max_points_for_dist);
        rand_indices = randperm(N, max_points_for_dist);
        points_data = points_data(rand_indices, :);
        N = max_points_for_dist;
    end

    % 1. compute all pairwise Euclidean distances
    % this is the most computationally intensive part (O(N^2))
    distances = pdist(points_data); % computes all pairwise distances (upper triangle)
    
    % get max distance to define 'r' range
    max_dist = max(distances);
    min_nonzero_dist = min(distances(distances > 0)); % find smallest non-zero distance

    % 2. define a range of 'r' values
    num_r_steps = 50; % number of different radii to test
    
    % generate r values logarithmically spaced
    % the range should be between the smallest non-zero distance and max_dist
    % ensure the lower bound is slightly above 0 to avoid log(0)
    r_values = logspace(log10(max(min_nonzero_dist / 10, eps)), log10(max_dist), num_r_steps);
    
    log_r = log(r_values);
    log_C_r = zeros(1, num_r_steps);

    % 3. compute C(r) for each r
    % we iterate through r_values and count distances less than r
    for k = 1:num_r_steps
        r = r_values(k);
        
        % count pairs where distance < r
        % 'distances < r' creates a logical array (0s and 1s)
        % sum of this array gives the count
        num_pairs_less_than_r = sum(distances < r);
        
        % correlation integral C(r)
        % N*(N-1)/2 is the total number of unique pairs
        total_unique_pairs = N * (N - 1) / 2;
        if total_unique_pairs > 0
            C_r = num_pairs_less_than_r / total_unique_pairs;
        else
            C_r = 0; % no pairs, C(r) is 0
        end

        % avoid log(0) if C_r is 0
        if C_r > 0
            log_C_r(k) = log(C_r);
        else
            log_C_r(k) = NaN; % mark as NaN to exclude from fitting/plotting
        end
    end

    % remove NaN values for plotting and fitting
    valid_indices = ~isnan(log_C_r);
    log_r_plot = log_r(valid_indices);
    log_C_r_plot = log_C_r(valid_indices);
    
    if isempty(log_r_plot)
        warning('No valid C(r) values computed for fitting. Correlation dimension cannot be calculated.');
        return;
    end

    % 4. plot log C(r) vs log r
    figure;
    plot(log_r_plot, log_C_r_plot, 'o', 'MarkerFaceColor', [0.7 0.7 0.7], 'MarkerEdgeColor', 'k');
    hold on;
    grid on;
    
    xlabel('log(r)');
    ylabel('log(C(r))');
    title('Correlation Integral for Hénon Attractor');

    % 5. fit a line to the linear scaling region
    % the linear scaling region is typically in the middle of the log-log plot
    % we need to select a range for fitting
    
    % visually inspect the plot or select a robust range.
    % for Hénon, log(r) between -2.5 and -0.5 is often a good linear region.
    % these values might need fine-tuning based on the number of points and actual plot.
    
    % Find indices corresponding to the linear region for fitting
    % This is an important step as the linear region isn't the whole plot.
    r_fit_start_log = -2.5; % approximate log(r) start of linear region
    r_fit_end_log = -0.5;   % approximate log(r) end of linear region
    
    fit_indices = find(log_r_plot >= r_fit_start_log & log_r_plot <= r_fit_end_log);
    
    if isempty(fit_indices)
        warning('No points found in the specified linear fitting region. Adjust r_fit_start_log/r_fit_end_log.');
        % Fallback: try fitting the middle 50% of the available data points
        mid_start = round(length(log_r_plot) * 0.25);
        mid_end = round(length(log_r_plot) * 0.75);
        if mid_start < 1, mid_start = 1; end
        if mid_end > length(log_r_plot), mid_end = length(log_r_plot); end
        fit_indices = mid_start:mid_end;
        
        if isempty(fit_indices)
            warning('Could not find a suitable region for linear fitting. Correlation dimension cannot be calculated.');
            return;
        end
        fprintf('  (Using fallback fitting region from log(r)=%.2f to log(r)=%.2f)\n', log_r_plot(fit_indices(1)), log_r_plot(fit_indices(end)));
    end

    x_fit = log_r_plot(fit_indices);
    y_fit = log_C_r_plot(fit_indices);

    coeffs = polyfit(x_fit, y_fit, 1);
    dimension = coeffs(1); % the slope is the correlation dimension

    % plot the fitted line
    plot(x_fit, polyval(coeffs, x_fit), 'r--', 'LineWidth', 1); % Red dashed line for fit
    
    title_str = sprintf('Correlation Integral for Hénon Attractor (D_2 \\approx %.3f)', dimension);
    title(title_str, 'Interpreter', 'tex');

    hold off;

    % 6. display dimension
    fprintf('Calculated Correlation Dimension (D_2) for Hénon Attractor: %.3f\n', dimension);

end
