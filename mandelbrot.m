% NAME: Elias Chokeir
% CLASS: math538
% PROFESSOR: Dr. Richard Carretero
% ASSIGNMENT: HW_07
% REDID: 825004915

% mandelbrot.m

function mandelbrot(xmin, xmax, ymin, ymax, iter, figname)
  % Generates the Mandelbrot Set
  % xmin, xmax, ymin, ymax: the range of the real and imaginary axes
  % iter: the number of iterations
  % figname: the name of the figure

  res = 500;
  x = linspace(xmin, xmax, res);
  y = linspace(ymin, ymax, res);

  % gen the matrix ahead of time
  m_set = zeros(res, res);

  for i = 1:res
    for j = 1:res
      c = x(j) + 1i * y(i); % current complex iter
      z = 0;
      iter_count = 0;

      while abs(z) < 2 && iter_count < iter
        z = z^2 + c; % define the logistic map
        iter_count = iter_count + 1; % count +1
      end

      if abs(z) >= 2 % diverges
        m_set(i, j) = 0;
      else % converges
        m_set(i, j) = 1;
      end
    end
  end

  figure;
    imagesc(x, y, m_set);
    colormap([0 0 0; 1 1 1]); % black (0), white (1)
    axis xy; % corrects the y-axis direction (imagesc flips it)
    axis equal tight;

    xlabel('Real Axis');
    ylabel('Imaginary Axis');
    title(figname, 'Interpreter', 'none');
    
    % bind ticks to be inside of plot
    xticks([-1.5, 0.6]);
    yticks([-1.0, 1.0]);

end
