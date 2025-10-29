% NAME: Elias Chokeir
% CLASS: math538
% PROFESSOR: Dr. Richard Carretero
% ASSIGNMENT: HW_07
% REDID: 825004915

% julia.m

function julia(xmin, xmax, ymin, ymax, c, iter, figname)
  % generates the julia Set
  % xmin, xmax, ymin, ymax: the range of the real and imaginary axes
  % c: the complex constant
  % iter: the number of iterations
  % figname: the name of the figure

  res = 500;
  x = linspace(xmin, xmax, res);
  y = linspace(ymin, ymax, res);

  % gen the matrix ahead of time
  j_set = zeros(res, res);

  for i = 1:res
    for j = 1:res
      z = x(j) + 1i * y(i); % current complex iter
      iter_count = 0;

      while abs(z) < 2 && iter_count < iter
        z = z^2 + c; % define the logistic map
        iter_count = iter_count + 1; % count +1
      end

      if abs(z) >= 2 % diverges
        j_set(i, j) = 0;
      else % converges
        j_set(i, j) = 1;
      end
    end
  end

  figure;
    imagesc(x, y, j_set);
    colormap([0 0 0; 1 1 1]); % black (0), white (1)
    axis xy; % corrects the y-axis direction (imagesc flips it)
    axis equal tight;

    xlabel('Real Axis');
    ylabel('Imaginary Axis');
    title(figname, 'Interpreter', 'none');
    
    % bind ticks to be inside of plot
    % switch based on name of graph
    switch figname
        case 'fig 4.11 The Julia Set (a)'
            xticks([-1.5, 1.5]);
            yticks([-1.5, 1.5]);
        case 'fig 4.11 The Julia Set (b)'
            xticks([-0.19, 0.01]);
            yticks([0.89, 1.09]);
        case 'fig 4.11 The Julia Set (c)'
            xticks([-1.3, 1.3]);
            yticks([-1.3, 1.3]);
        case 'fig 4.11 The Julia Set (d)'
            xticks([-1.3, 1.3]);
            yticks([-1.3, 1.3]);
    end
end
